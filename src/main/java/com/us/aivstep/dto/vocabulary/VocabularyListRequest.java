package com.us.aivstep.dto.vocabulary;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class VocabularyListRequest {

    @JsonProperty("topic_id")
    @NotNull(message = "Topic ID cannot be null")
    @Min(value = 1, message = "Topic ID must be at least 1")
    private Long topicId;

    @JsonProperty("filter")
    private String filter = "all"; // all, learned, not_learned

    @JsonProperty("level")
    private String level; // A1, A2, B1, B2, C1, C2 (optional)

    @JsonProperty("page")
    @Min(value = 1, message = "Page must be at least 1")
    private Integer page = 1; // 1-based pagination

    @JsonProperty("size")
    @Min(value = 1, message = "Size must be at least 1")
    private Integer size = 10;
}

