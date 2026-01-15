package com.us.aivstep.dto.flyer.fulltestpractice;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after starting a Flyer full test practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartFlyerFullTestPracticeResponse {
    
    private Long fullTestHistoryId;
    
    private Long testId;
    
    private String testName;
    
    private LocalDateTime startTime;
    
    private String status;
    
    private List<SectionInfo> sections;
    
    /**
     * Information about each section to be completed.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SectionInfo {
        private Long sectionId;
        private String sectionName;
        private EFlyerSkill skill;
        private Integer durationMinutes;
        private Integer partCount;
    }
}
