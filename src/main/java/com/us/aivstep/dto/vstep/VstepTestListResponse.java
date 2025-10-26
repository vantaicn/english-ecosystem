package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for paginated list of VSTEP tests.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepTestListResponse {
    
    private List<VstepTestOverviewResponse> tests;
    
    private Integer total;
    
    @JsonProperty("total_pages")
    private Integer totalPages;
    
    private Integer page;
    
    private Integer size;
}
