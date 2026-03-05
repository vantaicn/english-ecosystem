package com.us.aivstep.dto.notification;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.forum.NotificationType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * Request DTO for admin broadcast notification to all users.
 */
@Data
public class BroadcastNotificationRequest {

    private String title;

    @NotBlank(message = "Message is required")
    private String message;

    private String url;

    @NotNull(message = "Type is required")
    private NotificationType type;
}
