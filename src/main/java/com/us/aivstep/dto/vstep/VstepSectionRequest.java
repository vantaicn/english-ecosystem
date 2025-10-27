package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for creating/updating a VSTEP section.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSectionRequest {
    
    @NotNull(message = "Skill is required")
    private EVstepSkill skill;
    
    @NotNull(message = "Duration is required")
    @Min(value = 1, message = "Duration must be at least 1 minute")
    @JsonProperty("duration_minutes")
    private Integer durationMinutes;
    
    private String name;
    
    // TODO: Add parts array when part DTOs are created
}
