package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.PRONUNCIATION_NOT_FOUND;

import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.entity.Pronunciation;
import com.us.aivstep.entity.LearnPronunciationHistory;
import com.us.aivstep.repository.PronunciationRepository;
import com.us.aivstep.repository.LearnPronunciationHistoryRepository;
import com.us.aivstep.service.PronunciationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class PronunciationServiceImpl implements PronunciationService {

    private final PronunciationRepository pronunciationRepository;
    private final LearnPronunciationHistoryRepository learnPronunciationHistoryRepository;

    @Autowired
    public PronunciationServiceImpl(PronunciationRepository pronunciationRepository,
                                    LearnPronunciationHistoryRepository learnPronunciationHistoryRepository) {
        this.pronunciationRepository = pronunciationRepository;
        this.learnPronunciationHistoryRepository = learnPronunciationHistoryRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public PronunciationDetailResponse getPronunciationDetail(Long id) {
        Pronunciation pronunciation = pronunciationRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, PRONUNCIATION_NOT_FOUND));
        return PronunciationDetailResponse.fromEntity(pronunciation);
    }

    @Override
    @Transactional
    public LearnStatusResponse markPronunciationLearned(Long pronunciationId) {
        Long userId = com.us.aivstep.configs.AuthUtil.getCurrentUserId();
        java.util.Date now = new java.util.Date();
        LearnPronunciationHistory history =
            learnPronunciationHistoryRepository.findByLearnerIdAndPronunciationId(userId, pronunciationId)
                .orElseGet(() -> LearnPronunciationHistory.builder()
                    .learnerId(userId)
                    .pronunciationId(pronunciationId)
                    .build());
        if (history.getLearnedAt() == null) {
            history.setLearnedAt(now);
        } else {
            history.setReviewAt(now);
        }
        LearnPronunciationHistory saved = learnPronunciationHistoryRepository.save(history);
        return new LearnStatusResponse(saved.getLearnedAt(), saved.getReviewAt());
    }
}
