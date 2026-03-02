package com.us.aivstep.service;

import com.us.aivstep.dto.admin.CreateGrammarExerciseRequest;
import com.us.aivstep.dto.admin.UpdateGrammarExerciseRequest;
import com.us.aivstep.dto.exercise.GrammarExerciseListRequest;
import org.springframework.data.domain.Page;
import com.us.aivstep.dto.exercise.GrammarExerciseListResponse;
import com.us.aivstep.dto.exercise.GrammarExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseResponse;
import com.us.aivstep.entity.GrammarExercise;

public interface GrammarExerciseService {
    
    /**
     * List grammar exercises by grammar ID with pagination.
     *
     * @param request the list request with grammar ID and pagination
     * @return paginated list of grammar exercises
     */
    GrammarExerciseListResponse listExercises(GrammarExerciseListRequest request);
    
    /**
     * Submit a grammar exercise answer.
     *
     * @param request the submit request with exercise ID and user answer
     * @return response with correctness, correct answer, and explanation
     */
    SubmitGrammarExerciseResponse submitExercise(SubmitGrammarExerciseRequest request);
    
    /**
     * Get summary of grammar exercises for a specific grammar.
     *
     * @param grammarId the grammar ID
     * @return summary with total, correct, and incorrect counts
     */
    GrammarExerciseSummaryResponse getSummary(Long grammarId);

    // Admin CRUD methods
    GrammarExercise createExercise(CreateGrammarExerciseRequest request);

    GrammarExercise updateExercise(Long id, UpdateGrammarExerciseRequest request);

    void deleteExercise(Long id);

    Page<GrammarExercise> getAllForAdmin(int page, int size);
}

