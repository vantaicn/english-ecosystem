package com.us.aivstep.dto.flyer;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer section summary (basic info without parts details).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionSummary {
    
    private Long id;
    private EFlyerSkill skill;
    private Integer durationMinutes;
    private String name;
    private Integer partsCount;
    private Integer questionsCount;
}
