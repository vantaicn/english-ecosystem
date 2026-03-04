package com.us.aivstep.service;

import com.us.aivstep.dto.admin.CreateVocabularyRequest;
import com.us.aivstep.dto.admin.UpdateVocabularyRequest;
import com.us.aivstep.dto.common.LearnStatusResponse;
import org.springframework.data.domain.Page;
import com.us.aivstep.dto.vocabulary.VocabLevelSummaryResponse;
import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListRequest;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.entity.Vocabulary;
import java.util.List;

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

    // Admin CRUD methods
    Vocabulary createVocabulary(CreateVocabularyRequest request);

    Vocabulary updateVocabulary(Long id, UpdateVocabularyRequest request);

    void deleteVocabulary(Long id);

    Page<Vocabulary> getAllForAdmin(int page, int size);

    /**
     * Gets all vocabulary topics.
     *
     * @return list of topics with type VOCABULARY
     */
    List<Topic> getVocabularyTopics();
}
