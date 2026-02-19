package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for Flyers Speaking Part 4: Personal Questions.
 * Fields match the Python AI service schema.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Part4Response {
    private String part;

    private String fluency;

    private String content;

    @JsonProperty("vocabulary_range")
    private String vocabularyRange;

    @JsonProperty("grammar_feedback")
    private String grammarFeedback;

    private Double score;

    private String provider;
    private String model;

    @JsonProperty("tokens_used")
    private Integer tokensUsed;
}
