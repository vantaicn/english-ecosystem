package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.domain.Page;

/**
 * Response DTO for paginated list of reading parts.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Paginated list of reading parts")
public class ReadingPartListResponse {

    @Schema(description = "List of reading parts")
    private List<ReadingPartDetailResponse> parts;

    @Schema(description = "Current page number (0-indexed)", example = "0")
    private int currentPage;

    @Schema(description = "Total number of pages", example = "5")
    private int totalPages;

    @Schema(description = "Total number of parts", example = "48")
    private long totalElements;

    @Schema(description = "Number of parts per page", example = "10")
    private int pageSize;

    /**
     * Create response from page.
     */
    public static ReadingPartListResponse fromPage(Page<ReadingPartDetailResponse> page) {
        return ReadingPartListResponse.builder()
                .parts(page.getContent())
                .currentPage(page.getNumber())
                .totalPages(page.getTotalPages())
                .totalElements(page.getTotalElements())
                .pageSize(page.getSize())
                .build();
    }
}
