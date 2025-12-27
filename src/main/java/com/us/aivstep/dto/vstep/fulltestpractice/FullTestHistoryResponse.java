package com.us.aivstep.dto.vstep.fulltestpractice;

import com.us.aivstep.enums.vstep.ETestStatus;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for full test practice history list (pagination).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FullTestHistoryResponse {
    
    private List<FullTestHistoryItem> items;
    private Integer currentPage;
    private Integer pageSize;
    private Long totalItems;
    private Integer totalPages;
    
    /**
     * Individual history item in the list.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class FullTestHistoryItem {
        private Long fullTestHistoryId;
        private Long testId;
        private String testName;
        private LocalDateTime startTime;
        private LocalDateTime endTime;
        private Long durationSeconds;
        private ETestStatus status;
        private BigDecimal overallScore;
        private Integer completedSections;
        private Integer totalSections;
    }
}
