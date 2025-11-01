package com.us.aivstep.dto.vstep.practice;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for submitting practice answers.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SubmitPracticeResponse {
    
    private Long historyId;
    
    private String sessionId;
    
    private String status;
    
    private LocalDateTime submitTime;
    
    private List<SectionResultResponse> sections;
    
    private BigDecimal overallScore;
    
    private Boolean reviewAvailable;
}
