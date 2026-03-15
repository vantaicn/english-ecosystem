package com.us.aivstep.service;

import com.us.aivstep.entity.Notification;
import com.us.aivstep.enums.forum.NotificationType;

public interface NotificationService {

    /**
     * Create and send a notification.
        * Saves to database and sends through WebSocket and FCM.
     *
     * @param notification the notification to create
     * @return the saved notification
     */
    Notification createAndSendNotification(Notification notification);

    /**
     * Send a notification to all users in the system (broadcast).
        * Creates one notification per user and sends via WebSocket and FCM.
     *
     * @param title   the notification title
     * @param message the notification message
     * @param url     optional URL to link (may be null)
     * @param type    the notification type
     * @return the number of users who received the notification
     */
    int sendNotificationToAllUsers(String title, String message, String url, NotificationType type);

    /**
     * Mark notification as read.
     *
     * @param notificationId the notification ID
     * @return the updated notification
     */
    Notification markAsRead(Long notificationId);

    /**
     * Mark notification as deleted.
     *
     * @param notificationId the notification ID
     */
    void markAsDeleted(Long notificationId);
}

