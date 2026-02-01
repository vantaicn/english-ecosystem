package com.us.aivstep.dto.vstep.practice;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section configuration in practice start request.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Schema(description = "Section configuration for practice")
public class SectionDetailRequest {
    
    @NotNull(message = "Skill is required")
    @Schema(description = "Skill type: L, R, W, or S", example = "L")
    private EVstepSkill skill;
    
    @JsonProperty("part_numbers")
    @Schema(description = "List of part numbers to practice", example = "[1, 2, 3]")
    private List<Integer> partNumbers;
}
