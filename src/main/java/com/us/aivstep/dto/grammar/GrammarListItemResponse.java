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

    @JsonProperty("grammar_label")
    private String grammarLabel;

    @JsonProperty("learned_at")
    private Date learnedAt;

    @JsonProperty("review_at")
    private Date reviewAt;
}

