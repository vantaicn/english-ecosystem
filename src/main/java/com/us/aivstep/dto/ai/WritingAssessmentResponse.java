package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for writing assessment response from AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WritingAssessmentResponse {
    
    @JsonProperty("task_1_result")
    private TaskResult task1Result;
    
    @JsonProperty("task_2_result")
    private TaskResult task2Result;
    
    @JsonProperty("overall_score")
    private Double overallScore;
    
    @JsonProperty("overall_band_level")
    private String overallBandLevel;
    
    @JsonProperty("provider")
    private String provider;
    
    @JsonProperty("model")
    private String model;
    
    @JsonProperty("tokens_used")
    private Integer tokensUsed;
}
