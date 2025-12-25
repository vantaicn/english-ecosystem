package com.us.aivstep.dto.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Common pagination information DTO.
 * Used across all paginated responses for consistency.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PaginationInfo {
    private Integer currentPage;
    private Integer pageSize;
    private Long totalItems;
    private Integer totalPages;
}
