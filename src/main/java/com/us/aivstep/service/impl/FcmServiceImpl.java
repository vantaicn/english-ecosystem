package com.us.aivstep.service.impl;

import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.messaging.FirebaseMessagingException;
import com.google.firebase.messaging.Message;
import com.google.firebase.messaging.Notification;
import com.us.aivstep.entity.UserFcmToken;
import com.us.aivstep.enums.forum.NotificationType;
import com.us.aivstep.repository.UserFcmTokenRepository;
import com.us.aivstep.service.FcmService;
import com.us.aivstep.service.NotificationService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Slf4j
public class FcmServiceImpl implements FcmService {

    private final UserFcmTokenRepository userFcmTokenRepository;
    private final NotificationService notificationService;

    @Autowired
    public FcmServiceImpl(
        UserFcmTokenRepository userFcmTokenRepository,
        @Lazy NotificationService notificationService
    ) {
        this.userFcmTokenRepository = userFcmTokenRepository;
        this.notificationService = notificationService;
    }

    @Override
    @Transactional
    public UserFcmToken saveOrUpdateToken(Long userId, String token, String deviceType) {
        return userFcmTokenRepository.findByUserIdAndFcmToken(userId, token)
            .map(existing -> {
                existing.setDeviceType(deviceType);
                existing.setLastUpdatedAt(new Date());
                return userFcmTokenRepository.save(existing);
            })
            .orElseGet(() -> {
                UserFcmToken newToken = UserFcmToken.builder()
                    .userId(userId)
                    .fcmToken(token)
                    .deviceType(deviceType)
                    .build();
                return userFcmTokenRepository.save(newToken);
            });
    }

    @Override
    public void sendPush(String token, String title, String body) {
        Message message = Message.builder()
            .setToken(token)
            .setNotification(Notification.builder()
                .setTitle(title)
                .setBody(body)
                .build())
            .build();

        try {
            String response = FirebaseMessaging.getInstance().send(message);
            log.info("FCM message sent successfully: {}", response);
        } catch (FirebaseMessagingException e) {
            log.error("Failed to send FCM message to token {}: {}", token, e.getMessage());
        }
    }

    @Override
    @Transactional
    public void sendNotificationToUser(Long userId, String title, String body) {
        // 1. Save to notifications table
        com.us.aivstep.entity.Notification notification =
            com.us.aivstep.entity.Notification.builder()
                .userId(userId)
                .title(title)
                .message(body)
                .type(NotificationType.SYSTEM)
                .build();
        notificationService.createAndSendNotification(notification);

        // 2. Find all FCM tokens for this user
        List<UserFcmToken> tokens = userFcmTokenRepository.findByUserId(userId);

        // 3. Send push to each token
        for (UserFcmToken fcmToken : tokens) {
            sendPush(fcmToken.getFcmToken(), title, body);
        }
    }
}
