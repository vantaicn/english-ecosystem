package com.us.aivstep.service;

import com.us.aivstep.dto.admin.CreatePronunciationExerciseRequest;
import com.us.aivstep.dto.admin.UpdatePronunciationExerciseRequest;
import com.us.aivstep.dto.exercise.PronunciationExerciseListRequest;
import org.springframework.data.domain.Page;
import com.us.aivstep.dto.exercise.PronunciationExerciseListResponse;
import com.us.aivstep.dto.exercise.PronunciationExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitPronunciationExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitPronunciationExerciseResponse;
import com.us.aivstep.entity.PronunciationExercise;

public interface PronunciationExerciseService {
    
    /**
     * List pronunciation exercises by pronunciation ID with pagination.
     *
     * @param request the list request with pronunciation ID and pagination
     * @return paginated list of pronunciation exercises
     */
    PronunciationExerciseListResponse listExercises(PronunciationExerciseListRequest request);
    
    /**
     * Submit a pronunciation exercise answer.
     *
     * @param request the submit request with exercise ID, transcript, and audio URL
     * @return response with score, review, and correct answer
     */
    SubmitPronunciationExerciseResponse submitExercise(SubmitPronunciationExerciseRequest request);
    
    /**
     * Get summary of pronunciation exercises for a specific pronunciation.
     *
     * @param pronunciationId the pronunciation ID
     * @return summary with total and completed counts
     */
    PronunciationExerciseSummaryResponse getSummary(Long pronunciationId);

    // Admin CRUD methods
    PronunciationExercise createExercise(CreatePronunciationExerciseRequest request);

    PronunciationExercise updateExercise(Long id, UpdatePronunciationExerciseRequest request);

    void deleteExercise(Long id);

    Page<PronunciationExercise> getAllForAdmin(int page, int size);
}

