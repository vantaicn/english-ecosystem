package com.us.aivstep.dto.vstep;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for response after creating a VSTEP section.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateVstepSectionResponse {
    
    private String message;
    
    private VstepSectionDetailResponse section;
}
