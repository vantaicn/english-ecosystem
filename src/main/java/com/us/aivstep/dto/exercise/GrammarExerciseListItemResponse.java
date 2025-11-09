package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class GrammarExerciseListItemResponse {
    private Long id;
    private String question;
    private String extension;

    @JsonProperty("question_type")
    private String questionType;

    @JsonProperty("level")
    private String level;
}

