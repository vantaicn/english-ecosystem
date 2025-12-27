package com.us.aivstep.dto.vstep.fulltestpractice;

import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.enums.vstep.EVstepSkill;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for full test result.
 * Aggregates scores from all completed section histories.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FullTestResultResponse {
    
    private Long fullTestHistoryId;
    private Long testId;
    private String testName;
    private LocalDateTime startTime;
    private LocalDateTime endTime;
    private ETestStatus status;
    private BigDecimal overallScore;
    private Map<EVstepSkill, SectionResult> sectionResults;
    private String recommendation;  // AI-generated recommendation based on score
    private Long durationSeconds;
    
    /**
     * Result for each section in the full test.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SectionResult {
        private Long sectionHistoryId;
        private Long sectionId;
        private String sectionName;
        private EVstepSkill skill;
        private BigDecimal score;
        private ETestStatus status;
        private LocalDateTime startTime;
        private LocalDateTime endTime;
        private String review;  // AI review if available
    }
}
