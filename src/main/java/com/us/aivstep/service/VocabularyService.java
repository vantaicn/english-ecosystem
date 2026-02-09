package com.us.aivstep.service;

import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.vocabulary.VocabLevelSummaryResponse;
import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListRequest;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;

public interface VocabularyService {
    VocabularyDetailResponse getVocabularyDetail(Long id);

    VocabLevelSummaryResponse getLevelsSummary();

    LearnStatusResponse markVocabularyLearned(Long vocabId);

    VocabularyListResponse listVocabularies(VocabularyListRequest request);

    /**
     * Lists all vocabularies the current user has learned.
     *
     * @param learnedTodayOnly if true, only return vocabularies learned today
     * @return list of learned vocabularies with learned_at
     */
    VocabularyListResponse listLearnedVocabularies(boolean learnedTodayOnly);
}
