package com.us.aivstep.dto.grammar;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Date;
import lombok.Data;

@Data
public class GrammarListItemResponse {
    private Long id;
    private String name;
    private String content;
    private String example;

    @JsonProperty("label")
    private String label;

    @JsonProperty("learned_at")
    private Date learnedAt;

    @JsonProperty("next_review_at")
    private Date nextReviewAt;
}

