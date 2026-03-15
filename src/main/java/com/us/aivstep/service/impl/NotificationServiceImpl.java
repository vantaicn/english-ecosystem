package com.us.aivstep.service.impl;

import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.messaging.FirebaseMessagingException;
import com.google.firebase.messaging.Message;
import com.us.aivstep.entity.Notification;
import com.us.aivstep.entity.UserFcmToken;
import com.us.aivstep.enums.forum.NotificationStatus;
import com.us.aivstep.enums.forum.NotificationType;
import com.us.aivstep.repository.NotificationRepository;
import com.us.aivstep.repository.UserFcmTokenRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.NotificationService;
import com.us.aivstep.websocket.NotificationWebSocketHandler;
import java.util.Date;
import java.util.List;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
@Slf4j
public class NotificationServiceImpl implements NotificationService {

    private final NotificationRepository notificationRepository;
    private final NotificationWebSocketHandler webSocketHandler;
    private final UserFcmTokenRepository userFcmTokenRepository;
    private final UserRepository userRepository;

    @Autowired
    public NotificationServiceImpl(
        NotificationRepository notificationRepository,
        NotificationWebSocketHandler webSocketHandler,
        UserFcmTokenRepository userFcmTokenRepository,
        UserRepository userRepository
    ) {
        this.notificationRepository = notificationRepository;
        this.webSocketHandler = webSocketHandler;
        this.userFcmTokenRepository = userFcmTokenRepository;
        this.userRepository = userRepository;
    }

    @Override
    @Transactional
    public Notification createAndSendNotification(Notification notification) {
        // Set default values
        if (notification.getCreatedAt() == null) {
            notification.setCreatedAt(new Date());
        }
        if (notification.getStatus() == null) {
            notification.setStatus(NotificationStatus.UNREAD);
        }

        // Save to database
        Notification savedNotification = notificationRepository.save(notification);

        // Send through WebSocket
        webSocketHandler.sendNotificationToUser(savedNotification.getUserId(), savedNotification);

        // Send through Firebase push to all registered user devices
        sendFcmToUser(savedNotification.getUserId(), savedNotification.getTitle(), savedNotification.getMessage());

        return savedNotification;
    }

    private void sendFcmToUser(Long userId, String title, String body) {
        List<UserFcmToken> tokens = userFcmTokenRepository.findByUserId(userId);
        if (tokens.isEmpty()) {
            return;
        }

        String safeTitle = title != null ? title : "";
        String safeBody = body != null ? body : "";

        for (UserFcmToken token : tokens) {
            Message message = Message.builder()
                .setToken(token.getFcmToken())
                .setNotification(com.google.firebase.messaging.Notification.builder()
                    .setTitle(safeTitle)
                    .setBody(safeBody)
                    .build())
                .build();
            try {
                String response = FirebaseMessaging.getInstance().send(message);
                log.info("FCM message sent successfully: {}", response);
            } catch (FirebaseMessagingException e) {
                log.error("Failed to send FCM message to token {}: {}", token.getFcmToken(), e.getMessage());
            }
        }
    }

    @Override
    @Transactional
    public int sendNotificationToAllUsers(String title, String message, String url, NotificationType type) {
        List<Long> userIds = userRepository.findAllUserIds();
        for (Long userId : userIds) {
            Notification notification = Notification.builder()
                .userId(userId)
                .title(title != null ? title : "")
                .message(message != null ? message : "")
                .url(url)
                .type(type != null ? type : NotificationType.SYSTEM)
                .build();
            createAndSendNotification(notification);
        }
        return userIds.size();
    }

    @Override
    @Transactional
    public Notification markAsRead(Long notificationId) {
        Notification notification = notificationRepository.findById(notificationId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Notification not found"));

        notification.setStatus(NotificationStatus.READ);
        return notificationRepository.save(notification);
    }

    @Override
    @Transactional
    public void markAsDeleted(Long notificationId) {
        Notification notification = notificationRepository.findById(notificationId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Notification not found"));

        notification.setStatus(NotificationStatus.DELETED);
        notificationRepository.save(notification);
    }
}

