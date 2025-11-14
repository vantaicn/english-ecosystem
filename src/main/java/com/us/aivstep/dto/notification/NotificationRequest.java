package com.us.aivstep.dto.notification;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.forum.NotificationType;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class NotificationRequest {

    @JsonProperty("user_id")
    @NotNull(message = "User ID is required")
    @Min(value = 1, message = "User ID must be at least 1")
    private Long userId;

    private String title;

    @NotBlank(message = "Message is required")
    private String message;

    private String url;

    @NotNull(message = "Type is required")
    private NotificationType type;
}

