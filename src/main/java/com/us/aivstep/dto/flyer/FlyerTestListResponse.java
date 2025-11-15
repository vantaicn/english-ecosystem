package com.us.aivstep.dto.flyer;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for paginated list of Flyer tests.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerTestListResponse {
    
    private List<FlyerTestOverviewResponse> tests;
    private Integer total;
    private Integer totalPages;
    private Integer page;
    private Integer size;
}
