package com.us.aivstep.dto.vstep.practice;

import com.us.aivstep.enums.vstep.EVstepSkill;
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
public class SectionDetailRequest {
    
    @NotNull(message = "Skill is required")
    private EVstepSkill skill;
    
    private List<Integer> partNumbers;
}
