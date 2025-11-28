package com.us.aivstep.dto.forum;

import com.us.aivstep.enums.forum.CommentStatus;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating comment status request.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UpdateCommentStatusRequest {
    @NotNull(message = "Status is required")
    private CommentStatus status;
}

