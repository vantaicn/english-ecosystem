package com.us.aivstep.dto.vstep.sectionpractice;

import com.us.aivstep.enums.vstep.EVstepSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after starting a section practice session.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartSectionPracticeResponse {
    
    private Long historyId;
    
    private Long sectionId;
    
    private String sectionName;
    
    private EVstepSkill skill;
    
    private LocalDateTime startTime;
    
    private Integer durationMinutes;
    
    private List<PartSummary> parts;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartSummary {
        private Integer partNumber;
        private Integer questionCount;
    }
}
