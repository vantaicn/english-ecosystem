package com.us.aivstep.dto.forum;

import com.us.aivstep.enums.forum.PostStatus;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating post status request.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UpdatePostStatusRequest {
    @NotNull(message = "Status is required")
    private PostStatus status;
}

