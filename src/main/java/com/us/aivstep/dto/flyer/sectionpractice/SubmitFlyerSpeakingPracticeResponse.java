package com.us.aivstep.dto.flyer.sectionpractice;

import io.swagger.v3.oas.annotations.media.Schema;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after submitting Flyer Speaking practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer Speaking practice submit response")
public class SubmitFlyerSpeakingPracticeResponse {
    
    @Schema(description = "History ID", example = "58")
    private Long historyId;
    
    @Schema(description = "Practice status", example = "COMPLETED")
    private String status;
    
    @Schema(description = "Submit time")
    private LocalDateTime submitTime;
    
    @Schema(description = "Overall shields (1-5, Cambridge Flyers scale)", example = "3")
    private Double overallScore;
    
    @Schema(description = "Results for each part")
    private List<SpeakingPartResult> partResults;
    
    @Schema(description = "Whether review is available", example = "true")
    private Boolean reviewAvailable;
    
    @Schema(description = "Whether full test is completed (null if not part of full test)")
    private Boolean fullTestCompleted;
    
    // Speaking-specific AI assessment
    @Schema(description = "Speaking overall scores by criteria")
    private Map<String, SpeakingOverallScore> speakingOverallScores;
    
    @Schema(description = "Observations for each part")
    private List<SpeakingPartObservation> speakingPartObservations;
    
    @Schema(description = "Band level", example = "B1")
    private String bandLevel;
    
    @Schema(description = "Strengths")
    private List<String> strengths;
    
    @Schema(description = "Speaking errors by category")
    private Map<String, List<String>> speakingErrors;
    
    @Schema(description = "Improvements")
    private List<String> improvements;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Speaking part result")
    public static class SpeakingPartResult {
        @Schema(description = "Part number", example = "1")
        private String partNumber;
        
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @Schema(description = "Number of correct answers (may be null for speaking)")
        private Integer correctCount;
        
        @Schema(description = "Total number of questions", example = "2")
        private Integer totalQuestions;
        
        @Schema(description = "Part shields (1-5, Cambridge Flyers scale)", example = "3")
        private Double score;
        
        @Schema(description = "Whether this part was scored", example = "true")
        private Boolean scored;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Speaking overall score")
    public static class SpeakingOverallScore {
        @Schema(description = "Shields (1-5, Cambridge Flyers scale)", example = "4")
        private Double score;
        
        @Schema(description = "Comment")
        private String comment;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Speaking part observation")
    public static class SpeakingPartObservation {
        @Schema(description = "Part name", example = "Part 1")
        private String part;
        
        @Schema(description = "Key observations")
        private List<String> keyObservations;
    }
}
