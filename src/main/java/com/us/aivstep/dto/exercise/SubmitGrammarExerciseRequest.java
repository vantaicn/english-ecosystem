package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class SubmitGrammarExerciseRequest {

    @JsonProperty("grammar_exercise_id")
    @NotNull(message = "Grammar exercise ID is required")
    @Min(value = 1, message = "Grammar exercise ID must be at least 1")
    private Long grammarExerciseId;

    @JsonProperty("user_answer")
    @NotNull(message = "User answer is required")
    private String userAnswer;
}

