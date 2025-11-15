package com.us.aivstep.dto.flyer;

import com.us.aivstep.enums.vstep.ETestLabel;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer test detail response.
 * Can contain either section summaries or full section details.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerTestDetailResponse {
    
    private Long id;
    private String name;
    private ETestLabel testLabel;
    private Integer attemptCount;
    
    // For basic detail view
    private List<FlyerSectionSummary> sections;
    
    // For full detail view
    private List<FlyerSectionDetailResponse> sectionsDetail;
}
