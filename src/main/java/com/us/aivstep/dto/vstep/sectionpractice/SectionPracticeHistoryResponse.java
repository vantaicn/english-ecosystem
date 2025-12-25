package com.us.aivstep.dto.vstep.sectionpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for section practice history list with flat pagination structure.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SectionPracticeHistoryResponse {
    
    private List<SectionPracticeHistoryItem> items;
    
    // Pagination fields at the same level as items
    @JsonProperty("current_page")
    private int currentPage;
    
    @JsonProperty("page_size")
    private int pageSize;
    
    @JsonProperty("total_items")
    private long totalItems;
    
    @JsonProperty("total_pages")
    private int totalPages;
}
