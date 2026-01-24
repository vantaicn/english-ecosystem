package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class ListeningExerciseListRequest {

    @JsonProperty("topic_id")
    @NotNull(message = "Topic ID is required")
    @Min(value = 1, message = "Topic ID must be at least 1")
    private Long topicId;

    @JsonProperty("question_type")
    private String questionType; // Optional: filter by question type, "all" or null to get all types

    @JsonProperty("page")
    @Min(value = 1, message = "Page must be at least 1")
    private Integer page = 1; // 1-based pagination

    @JsonProperty("size")
    @Min(value = 1, message = "Size must be at least 1")
    private Integer size = 10;
}

