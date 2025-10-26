package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for VSTEP section summary.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSectionSummary {
    
    private Long id;
    
    private EVstepSkill skill;
    
    @JsonProperty("duration_minutes")
    private Integer durationMinutes;
    
    private String name;
    
    @JsonProperty("parts_count")
    private Integer partsCount;
    
    @JsonProperty("questions_count")
    private Integer questionsCount;
}
