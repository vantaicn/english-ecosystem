package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for VSTEP section overview (used in lists).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSectionOverviewResponse {
    
    private Long id;
    
    private EVstepSkill skill;
    
    @JsonProperty("duration_minutes")
    private Integer durationMinutes;
    
    private String name;
    
    @JsonProperty("test_id")
    private Long testId;
    
    @JsonProperty("test_name")
    private String testName;
    
    @JsonProperty("part_count")
    private Integer partCount;
    
    @JsonProperty("is_standalone")
    private Boolean isStandalone;
}
