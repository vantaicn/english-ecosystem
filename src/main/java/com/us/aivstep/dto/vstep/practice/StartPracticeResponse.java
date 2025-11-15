package com.us.aivstep.dto.vstep.practice;

import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for starting a VSTEP practice session.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StartPracticeResponse {
    
    private Long historyId;  // Use history ID as session ID
    
    private String type;
    
    private Long testId;
    
    private String testName;
    
    private LocalDateTime startTime;
    
    private List<PracticeSectionSummary> sections;
    
    private Integer estimatedDuration;
}
