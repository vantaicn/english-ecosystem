package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ListeningExerciseListItemResponse {
    private Long id;

    @JsonProperty("audio_url")
    private String audioUrl;

    private String transcript;

    private String question;

    @JsonProperty("question_type")
    private String questionType;

    @JsonProperty("level")
    private String level;
}

