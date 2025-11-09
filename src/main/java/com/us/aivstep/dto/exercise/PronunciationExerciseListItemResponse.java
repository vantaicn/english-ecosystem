package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class PronunciationExerciseListItemResponse {
    private Long id;
    private String question;

    @JsonProperty("audio_url")
    private String audioUrl;

    private String ipa;
    private String meaning;

    @JsonProperty("level")
    private String level;

    private String type;
}

