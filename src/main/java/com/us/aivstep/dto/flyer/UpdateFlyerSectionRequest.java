package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating a Flyer section.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UpdateFlyerSectionRequest {
    
    private EFlyerSkill skill;
    
    @Min(value = 1, message = "Duration must be at least 1 minute")
    @JsonProperty("duration_minutes")
    private Integer durationMinutes;
    
    @Size(max = 255, message = "Section name must not exceed 255 characters")
    private String name;
    
    @JsonProperty("test_id")
    private Long testId; // Optional - can change parent test or make standalone (null)
}
