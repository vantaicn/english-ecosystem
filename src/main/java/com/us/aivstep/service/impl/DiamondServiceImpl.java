package com.us.aivstep.service.impl;

import com.us.aivstep.dto.payment.DiamondBalanceResponse;
import com.us.aivstep.dto.payment.DiamondTransactionResponse;
import com.us.aivstep.entity.DiamondTransaction;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.payment.DiamondTransactionType;
import com.us.aivstep.repository.DiamondTransactionRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.DiamondService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
@Slf4j
public class DiamondServiceImpl implements DiamondService {

    private final DiamondTransactionRepository diamondTransactionRepository;
    private final UserRepository userRepository;

    public DiamondServiceImpl(DiamondTransactionRepository diamondTransactionRepository,
                              UserRepository userRepository) {
        this.diamondTransactionRepository = diamondTransactionRepository;
        this.userRepository = userRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public DiamondBalanceResponse getDiamondBalance(Long userId) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        Integer totalEarned = diamondTransactionRepository.getTotalDiamondsEarnedByUser(userId);
        Integer totalSpent = diamondTransactionRepository.getTotalDiamondsSpentByUser(userId);

        return DiamondBalanceResponse.builder()
            .currentBalance(user.getDiamond() != null ? user.getDiamond() : 0)
            .totalEarned(totalEarned != null ? totalEarned : 0)
            .totalSpent(totalSpent != null ? totalSpent : 0)
            .build();
    }

    @Override
    @Transactional
    public Integer addDiamonds(Long userId, Integer amount, String ruleCode, Long paymentTransactionId) {
        if (amount <= 0) {
            throw new IllegalArgumentException("Amount must be positive");
        }

        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        // Update user balance
        Integer currentBalance = user.getDiamond() != null ? user.getDiamond() : 0;
        Integer newBalance = currentBalance + amount;
        user.setDiamond(newBalance);
        userRepository.save(user);

        // Create diamond transaction record
        DiamondTransaction transaction = DiamondTransaction.builder()
            .userId(userId)
            .amount(amount)
            .definitionRuleCode(ruleCode)
            .transactionType(DiamondTransactionType.RECHARGE)
            .paymentTransactionId(paymentTransactionId)
            .balanceAfter(newBalance)
            .build();
        diamondTransactionRepository.save(transaction);

        log.info("Added {} diamonds to user {}. New balance: {}", amount, userId, newBalance);
        return newBalance;
    }

    @Override
    @Transactional
    public Integer deductDiamonds(Long userId, Integer amount, String ruleCode) {
        if (amount <= 0) {
            throw new IllegalArgumentException("Amount must be positive");
        }

        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        Integer currentBalance = user.getDiamond() != null ? user.getDiamond() : 0;
        
        if (currentBalance < amount) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, 
                "Insufficient diamonds. Current: " + currentBalance + ", Required: " + amount);
        }

        // Update user balance
        Integer newBalance = currentBalance - amount;
        user.setDiamond(newBalance);
        userRepository.save(user);

        // Create diamond transaction record (negative amount for deduction)
        DiamondTransaction transaction = DiamondTransaction.builder()
            .userId(userId)
            .amount(-amount) // Negative for deduction
            .definitionRuleCode(ruleCode)
            .transactionType(DiamondTransactionType.COST)
            .balanceAfter(newBalance)
            .build();
        diamondTransactionRepository.save(transaction);

        log.info("Deducted {} diamonds from user {}. New balance: {}", amount, userId, newBalance);
        return newBalance;
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DiamondTransactionResponse> getDiamondHistory(Long userId, Pageable pageable) {
        Page<DiamondTransaction> transactions = diamondTransactionRepository.findByUserId(userId, pageable);
        return transactions.map(DiamondTransactionResponse::fromEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public boolean hasSufficientDiamonds(Long userId, Integer requiredAmount) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));
        
        Integer currentBalance = user.getDiamond() != null ? user.getDiamond() : 0;
        return currentBalance >= requiredAmount;
    }
}
