package com.us.aivstep.service.impl;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.entity.FeatureList;
import com.us.aivstep.entity.TokenTransaction;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.payment.TokenTransactionType;
import com.us.aivstep.repository.FeatureListRepository;
import com.us.aivstep.repository.TokenTransactionRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.TokenDeductionService;
import java.time.Instant;
import java.util.Map;
import java.util.Optional;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of TokenDeductionService.
 * Maps AI feature config keys to feature_list codes and deducts tokens accordingly.
 */
@Slf4j
@Service
public class TokenDeductionServiceImpl implements TokenDeductionService {

    /**
     * Mapping from ai_features_config key → feature_list.code.
     * content_moderation is excluded (system feature, no charge).
     */
    private static final Map<String, String> AI_FEATURE_TO_CODE = Map.ofEntries(
        Map.entry("vstep-writing", "AI_WRITING_EVAL"),
        Map.entry("vstep-speaking", "AI_SPEAKING_EVAL"),
        Map.entry("flyers-writing", "AI_FLYERS_WRITING_EVAL"),
        Map.entry("flyers-speaking", "AI_FLYERS_SPEAKING_EVAL"),
        Map.entry("translation", "CONTEXT_TRANSLATION"),
        Map.entry("grammar_analyze", "GRAMMAR_ANALYZE"),
        Map.entry("grammar_enrich", "GRAMMAR_ENRICH"),
        Map.entry("grammar_exercise_explain", "GRAMMAR_EXERCISE_EXPLAIN"),
        Map.entry("chatbot", "AI_CHATBOT_RAG"),
        Map.entry("learning_analytics", "LEARNING_ANALYTICS")
    );

    private final FeatureListRepository featureListRepository;
    private final TokenTransactionRepository tokenTransactionRepository;
    private final UserRepository userRepository;

    public TokenDeductionServiceImpl(FeatureListRepository featureListRepository,
                                     TokenTransactionRepository tokenTransactionRepository,
                                     UserRepository userRepository) {
        this.featureListRepository = featureListRepository;
        this.tokenTransactionRepository = tokenTransactionRepository;
        this.userRepository = userRepository;
    }

    @Override
    @Transactional
    public void deductTokens(String aiFeatureKey) {
        // 1. Map AI feature key to feature_list code
        String featureCode = AI_FEATURE_TO_CODE.get(aiFeatureKey);
        if (featureCode == null) {
            // Unknown or excluded feature (e.g. content_moderation) — skip
            log.debug("No feature code mapping for AI key '{}', skipping token deduction", aiFeatureKey);
            return;
        }

        // 2. Find the feature and its token_demand
        Optional<FeatureList> featureOpt = featureListRepository.findByCode(featureCode);
        if (featureOpt.isEmpty()) {
            log.warn("Feature '{}' not found in feature_list, skipping token deduction", featureCode);
            return;
        }

        FeatureList feature = featureOpt.get();
        int tokenDemand = feature.getTokenDemand() != null ? feature.getTokenDemand() : 0;
        if (tokenDemand <= 0) {
            // Free feature — no deduction needed
            return;
        }

        // 3. Get current user and check balance
        Long userId = AuthUtil.getCurrentUserId();
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        int currentBalance = user.getTokenAmount() != null ? user.getTokenAmount() : 0;
        if (currentBalance < tokenDemand) {
            throw new ResponseStatusException(HttpStatus.PAYMENT_REQUIRED,
                "Insufficient tokens. Required: " + tokenDemand + ", available: " + currentBalance);
        }

        // 4. Deduct tokens
        int newBalance = currentBalance - tokenDemand;
        user.setTokenAmount(newBalance);
        userRepository.save(user);

        // 5. Record transaction
        TokenTransaction transaction = TokenTransaction.builder()
            .receiverId(userId)
            .amount(-tokenDemand)
            .transactionType(TokenTransactionType.GIVE)
            .featureCode(featureCode)
            .balanceAfter(newBalance)
            .createdAt(Instant.now())
            .build();
        tokenTransactionRepository.save(transaction);

        log.info("Deducted {} tokens from user {} for feature '{}'. New balance: {}",
            tokenDemand, userId, featureCode, newBalance);
    }
}
