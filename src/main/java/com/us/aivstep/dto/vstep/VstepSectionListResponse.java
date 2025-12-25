package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for paginated VSTEP section list response with flat pagination structure.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSectionListResponse {
    
    private List<VstepSectionOverviewResponse> items;
    
    // Flat pagination fields
    @JsonProperty("current_page")
    private int currentPage;
    
    @JsonProperty("page_size")
    private int pageSize;
    
    @JsonProperty("total_items")
    private long totalItems;
    
    @JsonProperty("total_pages")
    private int totalPages;
}
