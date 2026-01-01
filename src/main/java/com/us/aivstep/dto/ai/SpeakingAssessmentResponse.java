package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for speaking assessment response from AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SpeakingAssessmentResponse {
    
    @JsonProperty("overall_scores")
    private Map<String, OverallScore> overallScores;
    
    @JsonProperty("part_observations")
    private List<PartObservation> partObservations;
    
    @JsonProperty("final_score")
    private Double finalScore;
    
    @JsonProperty("band_level")
    private String bandLevel;
    
    @JsonProperty("strengths")
    private List<String> strengths;
    
    @JsonProperty("errors")
    private Map<String, List<String>> errors;
    
    @JsonProperty("improvements")
    private List<String> improvements;
    
    @JsonProperty("provider")
    private String provider;
    
    @JsonProperty("model")
    private String model;
    
    @JsonProperty("tokens_used")
    private Integer tokensUsed;
    
    /**
     * Nested class for overall score details.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class OverallScore {
        
        @JsonProperty("score")
        private Double score;
        
        @JsonProperty("comment")
        private String comment;
    }
    
    /**
     * Nested class for part observation details.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartObservation {
        
        @JsonProperty("part")
        private String part;
        
        @JsonProperty("key_observations")
        private List<String> keyObservations;
    }
}
