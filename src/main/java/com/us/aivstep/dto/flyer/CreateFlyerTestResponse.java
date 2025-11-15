package com.us.aivstep.dto.flyer;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for create Flyer test response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateFlyerTestResponse {
    
    private Long id;
    private String name;
    private Integer sectionsCount;
}
