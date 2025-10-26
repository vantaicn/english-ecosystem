package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for VSTEP section detailed response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSectionDetailResponse {
    
    private Long id;
    
    private EVstepSkill skill;
    
    @JsonProperty("duration_minutes")
    private Integer durationMinutes;
    
    private String name;
    
    @JsonProperty("test_id")
    private Long testId;
    
    @JsonProperty("test_name")
    private String testName;
    
    @JsonProperty("is_standalone")
    private Boolean isStandalone;
    
    // TODO: Add parts list when part DTOs are created
}
