package com.us.aivstep.dto.flyer.sectionpractice;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Paginated response for practice history.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionPracticeHistoryResponse {
    
    private List<FlyerSectionPracticeHistoryItem> items;
    
    private Integer currentPage;
    
    private Integer totalPages;
    
    private Long totalItems;
    
    private Boolean hasNext;
    
    private Boolean hasPrevious;
}
