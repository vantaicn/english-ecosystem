package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class SubmitGrammarExerciseResponse {

    @JsonProperty("is_correct")
    private Boolean isCorrect;

    @JsonProperty("correct_answer")
    private String correctAnswer;

    /**
     * Raw answer field from DB (same as correct_answer, for client reference).
     */
    private String answer;

    private String explanation;
}

