package com.us.aivstep.service;

import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListRequest;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;
import com.us.aivstep.dto.vocabulary.VocabLevelSummaryResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;

public interface VocabularyService {
    VocabularyDetailResponse getVocabularyDetail(Long id);

    VocabLevelSummaryResponse getLevelsSummary();

    LearnStatusResponse markVocabularyLearned(Long vocabId);
    
    VocabularyListResponse listVocabularies(VocabularyListRequest request);
}
