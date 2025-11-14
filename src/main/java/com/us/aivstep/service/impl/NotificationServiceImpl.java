package com.us.aivstep.service.impl;

import com.us.aivstep.entity.Notification;
import com.us.aivstep.enums.forum.NotificationStatus;
import com.us.aivstep.repository.NotificationRepository;
import com.us.aivstep.service.NotificationService;
import com.us.aivstep.websocket.NotificationWebSocketHandler;
import java.util.Date;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class NotificationServiceImpl implements NotificationService {

    private final NotificationRepository notificationRepository;
    private final NotificationWebSocketHandler webSocketHandler;

    @Autowired
    public NotificationServiceImpl(
        NotificationRepository notificationRepository,
        NotificationWebSocketHandler webSocketHandler
    ) {
        this.notificationRepository = notificationRepository;
        this.webSocketHandler = webSocketHandler;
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

        return savedNotification;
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

