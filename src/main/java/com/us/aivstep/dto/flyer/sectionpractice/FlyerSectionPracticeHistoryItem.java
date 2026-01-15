package com.us.aivstep.dto.flyer.sectionpractice;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Single history item for practice history list.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionPracticeHistoryItem {
    
    private Long historyId;
    
    private Long sectionId;
    
    private String sectionName;
    
    private EFlyerSkill skill;
    
    private LocalDateTime startTime;
    
    private LocalDateTime endTime;
    
    private Double score;
    
    private String status;
    
    private Boolean isPartOfFullTest;
    
    private Long fullTestHistoryId;
}
