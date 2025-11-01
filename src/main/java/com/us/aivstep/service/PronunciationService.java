package com.us.aivstep.service;

import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.dto.pronunciation.PronunciationListRequest;
import com.us.aivstep.dto.pronunciation.PronunciationListResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;

public interface PronunciationService {
    PronunciationDetailResponse getPronunciationDetail(Long id);

    LearnStatusResponse markPronunciationLearned(Long pronunciationId);
    
    PronunciationListResponse listPronunciations(PronunciationListRequest request);
}
