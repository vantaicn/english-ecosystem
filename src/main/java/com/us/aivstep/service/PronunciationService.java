package com.us.aivstep.service;

import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;

public interface PronunciationService {
    PronunciationDetailResponse getPronunciationDetail(Long id);

    LearnStatusResponse markPronunciationLearned(Long pronunciationId);
}
