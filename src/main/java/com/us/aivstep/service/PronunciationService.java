package com.us.aivstep.service;

import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;

public interface PronunciationService {
    PronunciationDetailResponse getPronunciationDetail(Long id);
}
