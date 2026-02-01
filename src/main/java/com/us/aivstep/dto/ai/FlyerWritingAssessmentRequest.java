package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer writing (Part 7 - Creative Writing) assessment request to AI service.
 * Designed for young learners (A2 level - Cambridge Flyers).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerWritingAssessmentRequest {
    
    /**
     * AI provider to use (e.g., "gemini@gemini-2.5-flash").
     */
    @JsonProperty("provider")
    private String provider;
    
    /**
     * Temperature for AI model response variability.
     */
    @JsonProperty("temperature")
    private Double temperature;
    
    /**
     * Student's written response (the story they wrote).
     */
    @JsonProperty("student_response")
    private String studentResponse;
    
    /**
     * Image URLs that serve as writing prompts.
     * Usually 3 images for Flyer Part 7.
     */
    @JsonProperty("image_prompts")
    private List<String> imagePrompts;
    
    /**
     * Target level for assessment (default: "A2" for Flyers).
     */
    @JsonProperty("target_level")
    @Builder.Default
    private String targetLevel = "A2";
    
    /**
     * Minimum expected word count (typically 20+ words for Flyers).
     */
    @JsonProperty("min_word_count")
    @Builder.Default
    private Integer minWordCount = 20;
}
