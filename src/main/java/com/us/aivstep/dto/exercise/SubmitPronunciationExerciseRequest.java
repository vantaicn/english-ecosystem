package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class SubmitPronunciationExerciseRequest {

    @JsonProperty("pronunciation_exercise_id")
    @NotNull(message = "Pronunciation exercise ID is required")
    @Min(value = 1, message = "Pronunciation exercise ID must be at least 1")
    private Long pronunciationExerciseId;

    @JsonProperty("user_answer_transcript")
    private String userAnswerTranscript;

    @JsonProperty("user_answer_audio_url")
    private String userAnswerAudioUrl;
}

