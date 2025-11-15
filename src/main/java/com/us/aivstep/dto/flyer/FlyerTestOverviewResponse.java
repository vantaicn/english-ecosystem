package com.us.aivstep.dto.flyer;

import com.us.aivstep.enums.vstep.ETestLabel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer test overview in list.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerTestOverviewResponse {
    
    private Long id;
    private String name;
    private ETestLabel testLabel;
    private Integer attemptCount;
    private Integer sectionsCount;
}
