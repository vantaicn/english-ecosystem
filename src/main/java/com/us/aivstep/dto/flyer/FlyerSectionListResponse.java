package com.us.aivstep.dto.flyer;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for paginated Flyer section list response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionListResponse {
    
    private List<FlyerSectionOverviewResponse> sections;
    
    private Integer page;
    
    private Integer size;
    
    private Long total;
    
    @Builder.Default
    private Integer pages = 0;
}
