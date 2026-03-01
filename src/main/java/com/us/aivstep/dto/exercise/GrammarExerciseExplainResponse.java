package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for grammar exercise explain: summary, detailed explanation,
 * grammar rules applied, and tip (AI-generated, easy to understand).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GrammarExerciseExplainResponse {

    /** 1-2 câu tóm tắt tại sao đáp án đúng (tiếng Việt). */
    private String summary;

    /** Giải thích chi tiết từng bước (tiếng Việt, Markdown nếu cần). */
    @JsonProperty("detailed_explanation")
    private String detailedExplanation;

    /** Danh sách quy tắc ngữ pháp áp dụng (bullet points, tiếng Việt). */
    @JsonProperty("grammar_rules_applied")
    private List<String> grammarRulesApplied;

    /** Mẹo nhớ hoặc lưu ý cho lần sau (tiếng Việt). */
    private String tip;

    private String provider;
    private String model;

    @JsonProperty("tokens_used")
    private Integer tokensUsed;
}
