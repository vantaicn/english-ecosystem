package com.us.aivstep.service;

import com.us.aivstep.dto.exercise.GrammarExerciseListRequest;
import com.us.aivstep.dto.exercise.GrammarExerciseListResponse;
import com.us.aivstep.dto.exercise.GrammarExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseResponse;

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
}

