package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for writing task assessment result from AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TaskResult {
    
    @JsonProperty("task_type")
    private String taskType;
    
    @JsonProperty("word_count")
    private Integer wordCount;
    
    @JsonProperty("scores")
    private Map<String, ScoreDetail> scores;
    
    @JsonProperty("final_score")
    private Double finalScore;
    
    @JsonProperty("weighted_score")
    private Double weightedScore;
    
    @JsonProperty("weight")
    private Double weight;
    
    @JsonProperty("band_level")
    private String bandLevel;
    
    @JsonProperty("strengths")
    private List<String> strengths;
    
    @JsonProperty("improvements")
    private List<String> improvements;
    
    @JsonProperty("advice")
    private String advice;
    
    /**
     * Nested class for individual score details.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ScoreDetail {
        
        @JsonProperty("score")
        private Double score;
        
        @JsonProperty("comment")
        private String comment;
    }
}
