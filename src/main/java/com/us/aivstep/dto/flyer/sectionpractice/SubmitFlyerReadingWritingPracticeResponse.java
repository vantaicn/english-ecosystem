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
 * Response after submitting Flyer Reading & Writing practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer Reading & Writing practice submit response")
public class SubmitFlyerReadingWritingPracticeResponse {
    
    @Schema(description = "History ID", example = "57")
    private Long historyId;
    
    @Schema(description = "Practice status", example = "COMPLETED")
    private String status;
    
    @Schema(description = "Submit time")
    private LocalDateTime submitTime;
    
    @Schema(description = "Overall shields (1-5, Cambridge Flyers scale)", example = "4")
    private Double overallScore;
    
    @Schema(description = "Results for each part")
    private List<ReadingWritingPartResult> partResults;
    
    @Schema(description = "Whether review is available", example = "true")
    private Boolean reviewAvailable;
    
    @Schema(description = "Whether full test is completed (null if not part of full test)")
    private Boolean fullTestCompleted;
    
    @Schema(description = "Section-level shields (1-5)", example = "4")
    private Integer sectionShields;
    
    @Schema(description = "Total correct answers across all parts", example = "35")
    private Integer sectionTotalCorrect;
    
    @Schema(description = "Total questions across all parts", example = "44")
    private Integer sectionTotalQuestions;
    
    // Writing-specific assessment (if any writing parts submitted)
    @Schema(description = "Writing task results (Part 6, 7)")
    private List<WritingTaskResult> writingTaskResults;
    
    @Schema(description = "Writing band level", example = "B1")
    private String writingBandLevel;
    
    @Schema(description = "Writing overall shields (1-5, Cambridge Flyers scale)", example = "4")
    private Double writingOverallScore;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Reading/Writing part result")
    public static class ReadingWritingPartResult {
        @Schema(description = "Part number", example = "1")
        private String partNumber;
        
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @Schema(description = "Number of correct answers", example = "9")
        private Integer correctCount;
        
        @Schema(description = "Total number of questions", example = "11")
        private Integer totalQuestions;
        
        @Schema(description = "Part shields (1-5, Cambridge Flyers scale)", example = "4")
        private Double score;
        
        @Schema(description = "Whether this part was scored", example = "true")
        private Boolean scored;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Writing task result")
    public static class WritingTaskResult {
        @Schema(description = "Task type", example = "Part 6")
        private String taskType;
        
        @Schema(description = "Word count", example = "45")
        private Integer wordCount;
        
        @Schema(description = "Detailed scores by criteria")
        private Map<String, ScoreDetail> detailedScores;
        
        @Schema(description = "Final score", example = "7.5")
        private Double finalScore;
        
        @Schema(description = "Weighted score", example = "3.75")
        private Double weightedScore;
        
        @Schema(description = "Weight", example = "0.5")
        private Double weight;
        
        @Schema(description = "Band level", example = "B1")
        private String bandLevel;
        
        @Schema(description = "Strengths")
        private List<String> strengths;
        
        @Schema(description = "Improvements")
        private List<String> improvements;
        
        @Schema(description = "Advice")
        private String advice;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Score detail")
    public static class ScoreDetail {
        @Schema(description = "Score", example = "8.0")
        private Double score;
        
        @Schema(description = "Comment")
        private String comment;
    }
}
