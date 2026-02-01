package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer writing (Part 7 - Creative Writing) assessment response from AI service.
 * Designed for young learners (A2 level - Cambridge Flyers).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerWritingAssessmentResponse {
    
    /**
     * Word count of the student's response.
     */
    @JsonProperty("word_count")
    private Integer wordCount;
    
    /**
     * Detailed scores for each criterion.
     * Keys: "content", "vocabulary", "grammar", "organization"
     */
    @JsonProperty("scores")
    private Map<String, ScoreDetail> scores;
    
    /**
     * Final calculated score (0-5 scale for Flyers, mapped to 0-10 internally).
     */
    @JsonProperty("final_score")
    private Double finalScore;
    
    /**
     * Band/Shield level achieved (e.g., "5 shields", "4 shields", etc.).
     */
    @JsonProperty("band_level")
    private String bandLevel;
    
    /**
     * List of strengths in the writing.
     */
    @JsonProperty("strengths")
    private List<String> strengths;
    
    /**
     * List of areas for improvement.
     */
    @JsonProperty("improvements")
    private List<String> improvements;
    
    /**
     * Personalized advice for the student (child-friendly language).
     */
    @JsonProperty("advice")
    private String advice;
    
    /**
     * Whether the story follows the picture prompts appropriately.
     */
    @JsonProperty("follows_prompts")
    private Boolean followsPrompts;
    
    /**
     * AI provider used.
     */
    @JsonProperty("provider")
    private String provider;
    
    /**
     * AI model used.
     */
    @JsonProperty("model")
    private String model;
    
    /**
     * Number of tokens used in the request.
     */
    @JsonProperty("tokens_used")
    private Integer tokensUsed;
    
    /**
     * Nested class for individual score details.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ScoreDetail {
        
        /**
         * Score value (0-5 scale).
         */
        @JsonProperty("score")
        private Double score;
        
        /**
         * Comment explaining the score (child-friendly).
         */
        @JsonProperty("comment")
        private String comment;
    }
}
