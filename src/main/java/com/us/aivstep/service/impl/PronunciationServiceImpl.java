package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.PRONUNCIATION_NOT_FOUND;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.admin.CreatePronunciationRequest;
import com.us.aivstep.dto.admin.UpdatePronunciationRequest;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.dto.pronunciation.PronunciationListItemResponse;
import com.us.aivstep.dto.pronunciation.PronunciationListRequest;
import com.us.aivstep.dto.pronunciation.PronunciationListResponse;
import com.us.aivstep.entity.LearnPronunciationHistory;
import com.us.aivstep.entity.Pronunciation;
import com.us.aivstep.repository.LearnPronunciationHistoryRepository;
import com.us.aivstep.repository.PronunciationRepository;
import com.us.aivstep.service.PronunciationService;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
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

    /**
     * Gets pronunciation detail by ID, including learning history for the current user.
     *
     * @param id the pronunciation ID
     * @return the pronunciation detail response
     */
    @Override
    @Transactional(readOnly = true)
    public PronunciationDetailResponse getPronunciationDetail(Long id) {
        Pronunciation pronunciation = pronunciationRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, PRONUNCIATION_NOT_FOUND));
        
        Long userId = AuthUtil.getCurrentUserId();
        LearnPronunciationHistory history = learnPronunciationHistoryRepository
            .findByLearnerIdAndPronunciationId(userId, id)
            .orElse(null);
        
        return PronunciationDetailResponse.fromEntity(pronunciation, history);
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
            history.setNextReviewAt(now);
        }
        LearnPronunciationHistory saved = learnPronunciationHistoryRepository.save(history);
        return new LearnStatusResponse(saved.getLearnedAt(), saved.getNextReviewAt());
    }

    @Override
    @Transactional(readOnly = true)
    public PronunciationListResponse listPronunciations(PronunciationListRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        // Validate and normalize filter
        String filter = request.getFilter();
        if (filter == null || (!filter.equals("all") && !filter.equals("learned") && !filter.equals("not_learned"))) {
            filter = "all";
        }

        Page<PronunciationRepository.PronunciationWithLearningInfo> pronunciationPage =
            pronunciationRepository.findPronunciationsWithLearningInfo(userId, filter, pageable);

        // Convert to response DTOs
        List<PronunciationListItemResponse> pronunciationList = pronunciationPage.getContent().stream()
            .map(this::convertToListItemResponse)
            .collect(Collectors.toList());

        PronunciationListResponse response = new PronunciationListResponse();
        response.setPronunciations(pronunciationList);
        response.setTotalPronunciations((int) pronunciationPage.getTotalElements());
        response.setTotalPages(pronunciationPage.getTotalPages());
        response.setCurrentPage(pronunciationPage.getNumber() + 1); // Convert back to 1-based
        response.setPageSize(pronunciationPage.getSize());

        return response;
    }

    private PronunciationListItemResponse convertToListItemResponse(
        PronunciationRepository.PronunciationWithLearningInfo info
    ) {
        PronunciationListItemResponse item = new PronunciationListItemResponse();
        item.setId(info.getId());
        item.setAudioUrl(info.getAudioUrl());
        item.setVideoUrl(info.getVideoUrl());
        item.setIpa(info.getIpa());
        item.setExplanation(info.getExplanation());
        item.setConfusingIpaId(info.getConfusingIpaId());
        item.setDifferentiation(info.getDifferentiation());
        item.setExample(info.getExample());
        item.setLearnedAt(info.getLearnedAt());
        item.setNextReviewAt(info.getNextReviewAt());
        return item;
    }

    @Override
    @Transactional
    public Pronunciation createPronunciation(CreatePronunciationRequest request) {
        Pronunciation pronunciation = Pronunciation.builder()
            .audioUrl(request.getAudioUrl())
            .videoUrl(request.getVideoUrl())
            .ipa(request.getIpa())
            .explanation(request.getExplanation())
            .confusingIpaId(request.getConfusingIpaId())
            .differentiation(request.getDifferentiation())
            .example(request.getExample())
            .build();
        return pronunciationRepository.save(pronunciation);
    }

    @Override
    @Transactional
    public Pronunciation updatePronunciation(Long id, UpdatePronunciationRequest request) {
        Pronunciation pronunciation = pronunciationRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, PRONUNCIATION_NOT_FOUND));

        if (request.getAudioUrl() != null) {
            pronunciation.setAudioUrl(request.getAudioUrl());
        }
        if (request.getVideoUrl() != null) {
            pronunciation.setVideoUrl(request.getVideoUrl());
        }
        if (request.getIpa() != null) {
            pronunciation.setIpa(request.getIpa());
        }
        if (request.getExplanation() != null) {
            pronunciation.setExplanation(request.getExplanation());
        }
        if (request.getConfusingIpaId() != null) {
            pronunciation.setConfusingIpaId(request.getConfusingIpaId());
        }
        if (request.getDifferentiation() != null) {
            pronunciation.setDifferentiation(request.getDifferentiation());
        }
        if (request.getExample() != null) {
            pronunciation.setExample(request.getExample());
        }
        return pronunciationRepository.save(pronunciation);
    }

    @Override
    @Transactional
    public void deletePronunciation(Long id) {
        Pronunciation pronunciation = pronunciationRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, PRONUNCIATION_NOT_FOUND));
        pronunciationRepository.delete(pronunciation);
    }
}
