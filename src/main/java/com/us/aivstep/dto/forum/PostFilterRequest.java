package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for filtering posts by various criteria.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PostFilterRequest {

    @JsonProperty("topic_id")
    private Long topicId;

    @JsonProperty("start_time")
    private Long startTime; // Unix timestamp (null = epoch time)

    @JsonProperty("end_time")
    private Long endTime; // Unix timestamp (null = current time)

    @JsonProperty("author_id")
    private Long authorId;

    @JsonProperty("page")
    @Min(value = 1, message = "Page must be at least 1")
    private Integer page = 1; // 1-based pagination (User-friendly)

    @JsonProperty("size")
    @Min(value = 1, message = "Size must be at least 1")
    private Integer size = 10;
}
