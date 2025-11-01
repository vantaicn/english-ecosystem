package com.us.aivstep.dto.vstep.practice;

import com.us.aivstep.enums.vstep.EVstepSkill;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for starting a VSTEP practice session.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StartPracticeRequest {
    
    @NotNull(message = "Test ID is required")
    private Long testId;
    
    private List<EVstepSkill> sections;
    
    private List<SectionDetailRequest> sectionDetails;
}
