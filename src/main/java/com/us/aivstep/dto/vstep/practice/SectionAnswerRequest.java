package com.us.aivstep.dto.vstep.practice;

import com.us.aivstep.enums.vstep.EVstepSkill;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section answers in submit request.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SectionAnswerRequest {
    
    private Long sectionId;
    
    private EVstepSkill skill;
    
    private List<PartAnswerRequest> parts;
}
