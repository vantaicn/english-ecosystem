package com.us.aivstep.dto.vstep.fulltestpractice;

import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.enums.vstep.EVstepSkill;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for checking full test progress/status.
 * Useful for frontend to track which sections have been completed.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FullTestStatusResponse {
    
    private Long fullTestHistoryId;
    private Long testId;
    private String testName;
    private ETestStatus status;
    private LocalDateTime startTime;
    private Integer completedSections;
    private Integer totalSections;
    private List<SectionProgress> sectionProgresses;
    
    /**
     * Progress information for each section.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SectionProgress {
        private Long sectionId;
        private String sectionName;
        private EVstepSkill skill;
        private Long sectionHistoryId;  // null if not started yet
        private ETestStatus status;     // null if not started yet
        private BigDecimal score;       // null if not completed
        private LocalDateTime startTime;
        private LocalDateTime endTime;
    }
}
