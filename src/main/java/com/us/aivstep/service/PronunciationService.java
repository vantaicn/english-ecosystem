package com.us.aivstep.service;

import com.us.aivstep.dto.admin.CreatePronunciationRequest;
import com.us.aivstep.dto.admin.UpdatePronunciationRequest;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.dto.pronunciation.PronunciationListRequest;
import com.us.aivstep.dto.pronunciation.PronunciationListResponse;
import com.us.aivstep.entity.Pronunciation;

public interface PronunciationService {
    PronunciationDetailResponse getPronunciationDetail(Long id);

    LearnStatusResponse markPronunciationLearned(Long pronunciationId);

    PronunciationListResponse listPronunciations(PronunciationListRequest request);

    // Admin CRUD methods
    Pronunciation createPronunciation(CreatePronunciationRequest request);

    Pronunciation updatePronunciation(Long id, UpdatePronunciationRequest request);

    void deletePronunciation(Long id);
}
