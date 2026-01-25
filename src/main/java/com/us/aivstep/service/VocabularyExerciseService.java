package com.us.aivstep.service;

import com.us.aivstep.dto.exercise.SubmitVocabularyExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitVocabularyExerciseResponse;
import com.us.aivstep.dto.exercise.VocabularyExerciseListRequest;
import com.us.aivstep.dto.exercise.VocabularyExerciseListResponse;
import com.us.aivstep.dto.exercise.VocabularyExerciseSummaryResponse;

public interface VocabularyExerciseService {
    
    /**
     * List vocabulary exercises by topic ID with pagination and priority sorting.
     *
     * @param request the list request with topic ID, pagination, and optional question type filter
     * @return paginated list of vocabulary exercises sorted by priority
     */
    VocabularyExerciseListResponse listExercises(VocabularyExerciseListRequest request);
    
    /**
     * Submit a vocabulary exercise answer.
     *
     * @param request the submit request with exercise ID and user answer
     * @return response with correctness, correct answer, and explanation
     */
    SubmitVocabularyExerciseResponse submitExercise(SubmitVocabularyExerciseRequest request);
    
    /**
     * Get summary of vocabulary exercises for a specific topic.
     *
     * @param topicId the topic ID
     * @return summary with total, correct, and incorrect counts
     */
    VocabularyExerciseSummaryResponse getSummary(Long topicId);
}
