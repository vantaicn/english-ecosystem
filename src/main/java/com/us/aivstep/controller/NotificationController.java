package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.NOTIFICATION_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.NOTIFICATION_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.NOTIFICATION_MARK_READ_SUCCESS;
import static com.us.aivstep.constant.Message.NOTIFICATION_UNREAD_COUNT_SUCCESS;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.notification.NotificationListResponse;
import com.us.aivstep.dto.notification.NotificationRequest;
import com.us.aivstep.dto.notification.NotificationResponse;
import com.us.aivstep.dto.notification.UnreadCountResponse;
import com.us.aivstep.entity.Notification;
import com.us.aivstep.enums.forum.NotificationStatus;
import com.us.aivstep.repository.NotificationRepository;
import com.us.aivstep.service.NotificationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/notifications")
@Tag(name = "Notification Management", description = "APIs for notification management")
public class NotificationController {

    private final NotificationService notificationService;
    private final NotificationRepository notificationRepository;

    @Autowired
    public NotificationController(
        NotificationService notificationService,
        NotificationRepository notificationRepository
    ) {
        this.notificationService = notificationService;
        this.notificationRepository = notificationRepository;
    }

    @Operation(summary = "List notifications",
        description = "Lists notifications for the current user with pagination")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Notifications retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = NotificationListResponse.class)))
    })
    @GetMapping
    public ResponseEntity<?> listNotifications(
        @Parameter(description = "Page number (1-based)", example = "1")
        @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10")
        @RequestParam(defaultValue = "10") Integer size) {

        Long userId = AuthUtil.getCurrentUserId();
        
        // Convert 1-based page to 0-based
        int zeroBasedPage = Math.max(0, page - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, size);

        Page<Notification> notificationPage = 
            notificationRepository.findByUserIdOrderByCreatedAtDesc(userId, pageable);

        List<NotificationResponse> notifications = notificationPage.getContent().stream()
            .map(this::convertToResponse)
            .collect(Collectors.toList());

        NotificationListResponse response = new NotificationListResponse();
        response.setNotifications(notifications);
        response.setTotalNotifications((int) notificationPage.getTotalElements());
        response.setTotalPages(notificationPage.getTotalPages());
        response.setCurrentPage(notificationPage.getNumber() + 1);
        response.setPageSize(notificationPage.getSize());

        Map<String, Object> result = new HashMap<>();
        result.put("message", NOTIFICATION_LIST_SUCCESS);
        result.put("data", response);
        return ResponseEntity.ok(result);
    }

    @Operation(summary = "Get unread count",
        description = "Gets the count of unread notifications for the current user")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Unread count retrieved successfully")
    })
    @GetMapping("/unread-count")
    public ResponseEntity<?> getUnreadCount() {
        Long userId = AuthUtil.getCurrentUserId();
        Long count = notificationRepository.countByUserIdAndStatus(userId, NotificationStatus.UNREAD);

        UnreadCountResponse response = new UnreadCountResponse();
        response.setUnreadCount(count.intValue());

        Map<String, Object> result = new HashMap<>();
        result.put("message", NOTIFICATION_UNREAD_COUNT_SUCCESS);
        result.put("data", response);
        return ResponseEntity.ok(result);
    }

    @Operation(summary = "Mark notification as read",
        description = "Marks a notification as read")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Notification marked as read successfully"),
        @ApiResponse(responseCode = "404", description = "Notification not found")
    })
    @PutMapping("/{id}/read")
    public ResponseEntity<?> markAsRead(
        @Parameter(description = "Notification ID", required = true)
        @PathVariable Long id) {

        Notification notification = notificationService.markAsRead(id);

        Map<String, Object> result = new HashMap<>();
        result.put("message", NOTIFICATION_MARK_READ_SUCCESS);
        result.put("data", convertToResponse(notification));
        return ResponseEntity.ok(result);
    }

    @Operation(summary = "Create notification (for testing)",
        description = "Creates a notification for testing purposes")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Notification created successfully")
    })
    @PostMapping
    public ResponseEntity<?> createNotification(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Notification data",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = NotificationRequest.class))
        )
        @Valid @RequestBody NotificationRequest request) {

        Notification notification = Notification.builder()
            .userId(request.getUserId())
            .title(request.getTitle())
            .message(request.getMessage())
            .url(request.getUrl())
            .type(request.getType())
            .build();

        Notification saved = notificationService.createAndSendNotification(notification);

        Map<String, Object> result = new HashMap<>();
        result.put("message", NOTIFICATION_CREATE_SUCCESS);
        result.put("data", convertToResponse(saved));
        return ResponseEntity.ok(result);
    }

    private NotificationResponse convertToResponse(Notification notification) {
        NotificationResponse response = new NotificationResponse();
        response.setId(notification.getId());
        response.setTitle(notification.getTitle());
        response.setMessage(notification.getMessage());
        response.setUrl(notification.getUrl());
        response.setType(notification.getType().name());
        response.setStatus(notification.getStatus().name());
        response.setCreatedAt(notification.getCreatedAt());
        return response;
    }
}

