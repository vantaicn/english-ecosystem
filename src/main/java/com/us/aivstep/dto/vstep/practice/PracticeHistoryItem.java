package com.us.aivstep.dto.vstep.practice;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for practice history item in list.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PracticeHistoryItem {
    
    private Long historyId;
    
    private String sessionId;
    
    private Long testId;
    
    private String testName;
    
    private String type;
    
    private String status;
    
    private LocalDateTime startTime;
    
    private LocalDateTime submitTime;
    
    private Integer duration;  // in minutes
    
    private BigDecimal overallScore;
    
    private Map<String, BigDecimal> sectionScores;
}
