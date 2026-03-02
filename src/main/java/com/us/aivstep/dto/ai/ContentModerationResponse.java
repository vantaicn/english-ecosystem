package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO from AI content moderation service.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ContentModerationResponse {

    @JsonProperty("post_id")
    private Long postId;

    /**
     * Whether the post is auto-approved.
     * true = pass >=80% criteria AND no mandatory violations.
     */
    private Boolean approved;

    /**
     * Whether the post violated any mandatory criterion.
     */
    @JsonProperty("mandatory_violation")
    private Boolean mandatoryViolation;

    @JsonProperty("total_criteria")
    private Integer totalCriteria;

    @JsonProperty("passed_criteria")
    private Integer passedCriteria;

    @JsonProperty("pass_rate")
    private Double passRate;

    @JsonProperty("criteria_results")
    private List<CriterionResult> criteriaResults;

    private String summary;

    private String provider;

    private String model;

    @JsonProperty("tokens_used")
    private Integer tokensUsed;

    /**
     * Result of a single moderation criterion check.
     */
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class CriterionResult {
        private String name;
        private Boolean passed;
        private Boolean mandatory;
        private String reason;
    }
}
