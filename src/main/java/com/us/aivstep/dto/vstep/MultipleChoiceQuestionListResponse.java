package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.domain.Page;

/**
 * Response DTO for paginated list of multiple choice questions.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Paginated list of multiple choice questions")
public class MultipleChoiceQuestionListResponse {

    @Schema(description = "List of questions")
    private List<MultipleChoiceQuestionDetailResponse> questions;

    @Schema(description = "Current page number (0-indexed)", example = "0")
    private int currentPage;

    @Schema(description = "Total number of pages", example = "5")
    private int totalPages;

    @Schema(description = "Total number of questions", example = "48")
    private long totalElements;

    @Schema(description = "Number of questions per page", example = "10")
    private int pageSize;

    /**
     * Create response from page.
     */
    public static MultipleChoiceQuestionListResponse fromPage(
            Page<MultipleChoiceQuestionDetailResponse> page) {
        return MultipleChoiceQuestionListResponse.builder()
                .questions(page.getContent())
                .currentPage(page.getNumber())
                .totalPages(page.getTotalPages())
                .totalElements(page.getTotalElements())
                .pageSize(page.getSize())
                .build();
    }
}
