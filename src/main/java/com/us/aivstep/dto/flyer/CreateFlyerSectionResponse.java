package com.us.aivstep.dto.flyer;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for response after creating a Flyer section.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateFlyerSectionResponse {
    
    private String message;
    
    private FlyerSectionDetailResponse section;
}
