package com.us.aivstep.dto.flyer.fulltestpractice;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.time.LocalDateTime;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Result response for completed Flyer full test.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerFullTestResultResponse {
    
    private Long fullTestHistoryId;
    
    private Long testId;
    
    private String testName;
    
    private LocalDateTime startTime;
    
    private LocalDateTime endTime;
    
    private Double overallScore;
    
    private String status;
    
    private String review;
    
    private String recommendation;
    
    private Map<EFlyerSkill, SectionResult> sectionResults;
    
    /**
     * Result for a single section.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SectionResult {
        private Long sectionHistoryId;
        private Long sectionId;
        private String sectionName;
        private EFlyerSkill skill;
        private Double score;
        private String status;
        private LocalDateTime completedAt;
    }
}
