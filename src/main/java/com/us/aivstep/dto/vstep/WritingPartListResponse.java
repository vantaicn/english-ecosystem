package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.domain.Page;

/**
 * Response DTO for paginated list of writing parts.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Paginated list of writing parts")
public class WritingPartListResponse {

    @Schema(description = "List of writing parts")
    private List<WritingPartDetailResponse> parts;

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
    public static WritingPartListResponse fromPage(Page<WritingPartDetailResponse> page) {
        return WritingPartListResponse.builder()
                .parts(page.getContent())
                .currentPage(page.getNumber())
                .totalPages(page.getTotalPages())
                .totalElements(page.getTotalElements())
                .pageSize(page.getSize())
                .build();
    }
}
