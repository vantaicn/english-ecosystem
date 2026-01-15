package com.us.aivstep.dto.flyer.fulltestpractice;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.time.LocalDateTime;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Status response for an in-progress Flyer full test.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerFullTestStatusResponse {
    
    private Long fullTestHistoryId;
    
    private Long testId;
    
    private String testName;
    
    private LocalDateTime startTime;
    
    private String status;
    
    private Integer completedSections;
    
    private Integer totalSections;
    
    private Double progressPercentage;
    
    private Map<EFlyerSkill, SectionStatus> sectionStatuses;
    
    /**
     * Status for a single section.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SectionStatus {
        private Long sectionId;
        private String sectionName;
        private EFlyerSkill skill;
        private String status;
        private Long sectionHistoryId;
        private Double score;
    }
}
