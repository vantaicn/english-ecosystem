package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for creating a new post.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CreatePostRequest {

    @NotBlank(message = "Title cannot be empty")
    @Size(min = 1, max = 500, message = "Title must be between 1 and 500 characters")
    private String title;

    @NotBlank(message = "Content cannot be empty")
    @Size(min = 10, max = 5000, message = "Content must be between 10 and 5000 characters")
    private String content;

    @NotNull(message = "Topic ID cannot be null")
    @JsonProperty("topic_id")
    private Long topicId;

    @Size(max = 255, message = "Slug must not exceed 255 characters")
    private String slug;
}
