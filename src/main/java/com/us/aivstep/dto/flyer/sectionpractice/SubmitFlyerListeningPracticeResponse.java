package com.us.aivstep.dto.flyer.sectionpractice;

import io.swagger.v3.oas.annotations.media.Schema;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after submitting Flyer Listening practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer Listening practice submit response")
public class SubmitFlyerListeningPracticeResponse {
    
    @Schema(description = "History ID", example = "56")
    private Long historyId;
    
    @Schema(description = "Practice status", example = "COMPLETED")
    private String status;
    
    @Schema(description = "Submit time")
    private LocalDateTime submitTime;
    
    @Schema(description = "Overall shields (1-5, Cambridge Flyers scale)", example = "3")
    private Double overallScore;
    
    @Schema(description = "Results for each part")
    private List<ListeningPartResult> partResults;
    
    @Schema(description = "Whether review is available", example = "true")
    private Boolean reviewAvailable;
    
    @Schema(description = "Whether full test is completed (null if not part of full test)")
    private Boolean fullTestCompleted;
    
    @Schema(description = "Section-level shields (1-5)", example = "3")
    private Integer sectionShields;
    
    @Schema(description = "Total correct answers across all parts", example = "15")
    private Integer sectionTotalCorrect;
    
    @Schema(description = "Total questions across all parts", example = "25")
    private Integer sectionTotalQuestions;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Listening part result")
    public static class ListeningPartResult {
        @Schema(description = "Part number", example = "1")
        private String partNumber;
        
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @Schema(description = "Number of correct answers", example = "5")
        private Integer correctCount;
        
        @Schema(description = "Total number of questions", example = "6")
        private Integer totalQuestions;
        
        @Schema(description = "Part shields (1-5, Cambridge Flyers scale)", example = "3")
        private Double score;
        
        @Schema(description = "Whether this part was scored", example = "true")
        private Boolean scored;
    }
}
