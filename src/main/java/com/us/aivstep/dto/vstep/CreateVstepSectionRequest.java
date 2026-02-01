package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for creating a standalone VSTEP section.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for creating a new VSTEP section")
public class CreateVstepSectionRequest {
    
    @NotNull(message = "Skill is required")
    @Schema(description = "Skill type: L (Listening), R (Reading), W (Writing), S (Speaking)", example = "L")
    private EVstepSkill skill;
    
    @NotNull(message = "Duration is required")
    @Min(value = 1, message = "Duration must be at least 1 minute")
    @JsonProperty("duration_minutes")
    @Schema(description = "Duration of the section in minutes", example = "45")
    private Integer durationMinutes;
    
    @Size(max = 255, message = "Section name must not exceed 255 characters")
    @Schema(description = "Name of the section", example = "VSTEP Listening Practice 1")
    private String name;
    
    @JsonProperty("test_id")
    @Schema(description = "Optional test ID to attach this section to", example = "1")
    private Long testId;
}
