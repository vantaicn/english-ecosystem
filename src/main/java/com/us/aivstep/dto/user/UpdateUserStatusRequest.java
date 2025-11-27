package com.us.aivstep.dto.user;

import com.us.aivstep.enums.user.EStatus;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * DTO for updating user status request.
 */
@Data
public class UpdateUserStatusRequest {
    @NotNull(message = "Status is required")
    private EStatus status;
}


