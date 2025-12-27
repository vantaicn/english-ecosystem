package com.us.aivstep.dto.vstep.fulltestpractice;

import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.enums.vstep.EVstepSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO when starting a full test practice.
 * Contains full test history ID and basic section information (without part details).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartFullTestPracticeResponse {
    
    private Long fullTestHistoryId;
    private Long testId;
    private String testName;
    private LocalDateTime startTime;
    private ETestStatus status;
    private List<SectionInfo> sections;
    private Integer estimatedDurationMinutes;
    
    /**
     * Basic information about each section in the test.
     * Frontend will call section practice API for each section separately.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SectionInfo {
        private Long sectionId;
        private String sectionName;
        private EVstepSkill skill;
        private Integer durationMinutes;
        private Integer order;  // Order in which sections should be taken
    }
}
