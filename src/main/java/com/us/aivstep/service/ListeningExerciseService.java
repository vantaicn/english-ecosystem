package com.us.aivstep.service;

import com.us.aivstep.dto.admin.CreateListeningExerciseRequest;
import com.us.aivstep.dto.admin.UpdateListeningExerciseRequest;
import com.us.aivstep.dto.exercise.ListeningExerciseListRequest;
import org.springframework.data.domain.Page;
import com.us.aivstep.dto.exercise.ListeningExerciseListResponse;
import com.us.aivstep.dto.exercise.ListeningExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseResponse;
import com.us.aivstep.entity.ListeningExercise;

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

    // Admin CRUD methods
    ListeningExercise createExercise(CreateListeningExerciseRequest request);

    ListeningExercise updateExercise(Long id, UpdateListeningExerciseRequest request);

    void deleteExercise(Long id);

    Page<ListeningExercise> getAllForAdmin(int page, int size);
}

