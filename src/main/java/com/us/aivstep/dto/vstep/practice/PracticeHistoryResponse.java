package com.us.aivstep.dto.vstep.practice;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for practice history list.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PracticeHistoryResponse {
    
    private List<PracticeHistoryItem> items;
    
    private PaginationInfo pagination;
    
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    @Builder
    public static class PaginationInfo {
        private Integer currentPage;
        private Integer pageSize;
        private Long totalItems;
        private Integer totalPages;
    }
}
