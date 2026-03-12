package com.us.aivstep.dto.notification;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Min;
import lombok.Data;

@Data
public class FcmTokenRequest {

    @JsonProperty("user_id")
    @NotNull(message = "User ID is required")
    @Min(value = 1, message = "User ID must be at least 1")
    private Long userId;

    @NotBlank(message = "FCM token is required")
    private String token;

    @JsonProperty("device_type")
    private String deviceType;
}
