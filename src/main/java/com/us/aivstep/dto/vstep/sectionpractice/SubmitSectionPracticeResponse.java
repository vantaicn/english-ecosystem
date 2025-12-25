package com.us.aivstep.dto.vstep.sectionpractice;

import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after submitting section practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SubmitSectionPracticeResponse {
    
    private Long historyId;
    
    private String status;
    
    private LocalDateTime submitTime;
    
    private Double overallScore;
    
    private List<PartResult> partResults;
    
    private Boolean reviewAvailable;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartResult {
        private Integer partNumber;
        private Long partId;
        private Integer correctCount;
        private Integer totalQuestions;
        private Double score;
        private Boolean scored;
    }
}
