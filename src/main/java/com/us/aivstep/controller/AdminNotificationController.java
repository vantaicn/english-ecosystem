package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.NOTIFICATION_BROADCAST_SUCCESS;

import com.us.aivstep.dto.notification.BroadcastNotificationRequest;
import com.us.aivstep.service.NotificationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Admin controller for sending broadcast notifications to all users.
 */
@RestController
@RequestMapping("/api/v1/admin/notifications")
@PreAuthorize("hasRole('ADMIN')")
@Tag(name = "31. Admin Notifications", description = "Admin APIs for broadcast notifications")
public class AdminNotificationController {

    private final NotificationService notificationService;

    public AdminNotificationController(NotificationService notificationService) {
        this.notificationService = notificationService;
    }

    /**
     * Sends a notification to all users in the system.
     *
     * @param request the broadcast notification request (title, message, url, type)
     * @return response with message and count of users notified
     */
    @Operation(summary = "Broadcast notification to all users",
        description = "Creates and sends a notification to every user. Each user receives the same title, message, optional url and type.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Broadcast sent successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(example = "{\"message\":\"notification.broadcast.success\",\"data\":{\"users_notified\":42}}")))
    })
    @PostMapping("/broadcast")
    public ResponseEntity<?> broadcastToAllUsers(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Notification content (title, message, optional url, type)",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = BroadcastNotificationRequest.class)))
        @Valid @RequestBody BroadcastNotificationRequest request) {

        int count = notificationService.sendNotificationToAllUsers(
            request.getTitle(),
            request.getMessage(),
            request.getUrl(),
            request.getType()
        );

        Map<String, Object> data = new HashMap<>();
        data.put("users_notified", count);

        Map<String, Object> result = new HashMap<>();
        result.put("message", NOTIFICATION_BROADCAST_SUCCESS);
        result.put("data", data);
        return ResponseEntity.ok(result);
    }
}
