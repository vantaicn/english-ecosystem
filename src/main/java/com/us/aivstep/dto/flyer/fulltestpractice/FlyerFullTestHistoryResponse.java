package com.us.aivstep.dto.flyer.fulltestpractice;

import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Paginated response for full test history.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerFullTestHistoryResponse {
    
    private List<HistoryItem> items;
    
    private Integer currentPage;
    
    private Integer totalPages;
    
    private Long totalItems;
    
    private Boolean hasNext;
    
    private Boolean hasPrevious;
    
    /**
     * Single full test history item.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class HistoryItem {
        private Long fullTestHistoryId;
        private Long testId;
        private String testName;
        private LocalDateTime startTime;
        private LocalDateTime endTime;
        private Double score;
        private String status;
        private Integer completedSections;
        private Integer totalSections;
    }
}
