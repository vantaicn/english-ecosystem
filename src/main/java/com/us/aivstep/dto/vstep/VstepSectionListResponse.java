package com.us.aivstep.dto.vstep;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for paginated VSTEP section list response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSectionListResponse {
    
    private List<VstepSectionOverviewResponse> sections;
    
    private Integer page;
    
    private Integer size;
    
    private Long total;
    
    @Builder.Default
    private Integer pages = 0;
}
