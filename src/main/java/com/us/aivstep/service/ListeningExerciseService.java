package com.us.aivstep.service;

import com.us.aivstep.dto.exercise.ListeningExerciseListRequest;
import com.us.aivstep.dto.exercise.ListeningExerciseListResponse;
import com.us.aivstep.dto.exercise.ListeningExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseResponse;

public interface ListeningExerciseService {
    
    /**
     * List listening exercises by topic ID with pagination.
     *
     * @param request the list request with topic ID and pagination
     * @return paginated list of listening exercises
     */
    ListeningExerciseListResponse listExercises(ListeningExerciseListRequest request);
    
    /**
     * Submit a listening exercise answer.
     *
     * @param request the submit request with exercise ID and user answer
     * @return response with correctness, correct answer, and transcript
     */
    SubmitListeningExerciseResponse submitExercise(SubmitListeningExerciseRequest request);
    
    /**
     * Get summary of listening exercises for a specific topic.
     *
     * @param topicId the topic ID
     * @return summary with total, correct, and incorrect counts
     */
    ListeningExerciseSummaryResponse getSummary(Long topicId);
}

