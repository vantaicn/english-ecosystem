package com.us.aivstep.dto.grammar;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for grammar enrich: summary explanation + 2 additional examples
 * with sentence, translation and detailed explanation.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GrammarEnrichResponse {

    /** Giải thích tóm tắt bằng AI giúp người học nắm nhanh (tiếng Việt). */
    @JsonProperty("summary_explanation")
    private String summaryExplanation;

    /** Đúng 2 ví dụ bổ sung, mỗi ví dụ có sentence, translation, explanation. */
    @JsonProperty("additional_examples")
    private List<EnrichedExampleItem> additionalExamples;

    private String provider;
    private String model;

    @JsonProperty("tokens_used")
    private Integer tokensUsed;

    /**
     * One extra example with sentence, translation and detailed explanation.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class EnrichedExampleItem {
        /** Câu ví dụ tiếng Anh. */
        private String sentence;
        /** Bản dịch tiếng Việt. */
        private String translation;
        /** Giải thích chi tiết (tiếng Việt, Markdown nếu cần). */
        private String explanation;
    }
}
