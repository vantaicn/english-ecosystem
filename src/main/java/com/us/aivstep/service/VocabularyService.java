package com.us.aivstep.service;

import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;

public interface VocabularyService {
    VocabularyDetailResponse getVocabularyDetail(Long id);
}
