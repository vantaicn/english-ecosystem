package com.us.aivstep.service;

import com.us.aivstep.entity.Notification;

public interface NotificationService {
    
    /**
     * Create and send a notification.
     * Saves to database and sends through WebSocket.
     *
     * @param notification the notification to create
     * @return the saved notification
     */
    Notification createAndSendNotification(Notification notification);
    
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

