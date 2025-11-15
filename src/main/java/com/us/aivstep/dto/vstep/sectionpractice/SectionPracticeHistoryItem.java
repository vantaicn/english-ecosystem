package com.us.aivstep.dto.vstep.sectionpractice;

import com.us.aivstep.enums.vstep.EVstepSkill;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Item in section practice history list.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SectionPracticeHistoryItem {
    
    private Long historyId;
    
    private Long sectionId;
    
    private String sectionName;
    
    private EVstepSkill skill;
    
    private LocalDateTime startTime;
    
    private LocalDateTime submitTime;
    
    private Long durationSeconds;
    
    private String status;
    
    private Double score;
}
