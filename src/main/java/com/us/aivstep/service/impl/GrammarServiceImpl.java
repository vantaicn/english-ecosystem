package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.GRAMMAR_NOT_FOUND;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.entity.Grammar;
import com.us.aivstep.entity.LearnGrammarHistory;
import com.us.aivstep.repository.LearnGrammarHistoryRepository;
import com.us.aivstep.repository.GrammarRepository;
import com.us.aivstep.service.GrammarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class GrammarServiceImpl implements GrammarService {

    private final GrammarRepository grammarRepository;
    private final LearnGrammarHistoryRepository learnGrammarHistoryRepository;

    @Autowired
    public GrammarServiceImpl(GrammarRepository grammarRepository,
                              LearnGrammarHistoryRepository learnGrammarHistoryRepository) {
        this.grammarRepository = grammarRepository;
        this.learnGrammarHistoryRepository = learnGrammarHistoryRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public GrammarDetailResponse getGrammarDetail(Long id) {
        Grammar grammar = grammarRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, GRAMMAR_NOT_FOUND));
        return GrammarDetailResponse.fromEntity(grammar);
    }

    @Override
    @Transactional
    public LearnStatusResponse markGrammarLearned(Long grammarId) {
        Long userId = com.us.aivstep.configs.AuthUtil.getCurrentUserId();
        java.util.Date now = new java.util.Date();
        LearnGrammarHistory history = learnGrammarHistoryRepository.findByLearnerIdAndGrammarId(userId, grammarId)
            .orElseGet(() -> LearnGrammarHistory.builder()
                .learnerId(userId)
                .grammarId(grammarId)
                .build());
        if (history.getLearnedAt() == null) {
            history.setLearnedAt(now);
        } else {
            history.setReviewAt(now);
        }
        LearnGrammarHistory saved = learnGrammarHistoryRepository.save(history);
        return new LearnStatusResponse(saved.getLearnedAt(), saved.getReviewAt());
    }
}