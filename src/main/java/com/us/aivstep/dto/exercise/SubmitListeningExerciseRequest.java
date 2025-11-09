package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class SubmitListeningExerciseRequest {

    @JsonProperty("listening_exercise_id")
    @NotNull(message = "Listening exercise ID is required")
    @Min(value = 1, message = "Listening exercise ID must be at least 1")
    private Long listeningExerciseId;

    @JsonProperty("user_answer")
    @NotNull(message = "User answer is required")
    private String userAnswer;
}

