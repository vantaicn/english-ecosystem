package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for creating a new comment.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CreateCommentRequest {
    
    @NotBlank(message = "Content cannot be empty")
    @Size(min = 1, max = 2000, message = "Content must be between 1 and 2000 characters")
    private String content;
    
    @NotNull(message = "Post ID cannot be null")
    @JsonProperty("post_id")
    private Long postId;
    
    @JsonProperty("parent_comment_id")
    private Long parentCommentId;
}
