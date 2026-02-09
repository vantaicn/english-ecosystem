package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.Data;

/**
 * Request DTO for listing vocabulary exercises.
 *
 * <p>topic_ids: list of topic IDs to include (vocabularies from any of these topics).
 *
 * <p>Question type filter:
 * - "REWRITE_WORD": Câu hỏi tiếng Việt, viết từ tiếng Anh
 * - "MATCH_COLUMNS": Nối cột (từ tiếng Anh với nghĩa tiếng Việt)
 * - "MULTIPLE_CHOICE": Trắc nghiệm 4 lựa chọn
 * - "all" or null: Get all types
 */
@Data
public class VocabularyExerciseListRequest {

    @JsonProperty("topic_ids")
    @NotNull(message = "Topic IDs are required")
    @NotEmpty(message = "At least one topic ID is required")
    private List<@Min(value = 1, message = "Each topic ID must be at least 1") Long> topicIds;

    @JsonProperty("question_type")
    private String questionType; // Optional: filter by question type, "all" or null to get all types

    @JsonProperty("page")
    @Min(value = 1, message = "Page must be at least 1")
    private Integer page = 1; // 1-based pagination

    @JsonProperty("size")
    @Min(value = 1, message = "Size must be at least 1")
    private Integer size = 10;
}
