package com.us.aivstep.service;

import com.us.aivstep.entity.UserFcmToken;

public interface FcmService {

    /**
     * Save or update an FCM token for a user.
     */
    UserFcmToken saveOrUpdateToken(Long userId, String token, String deviceType);

    /**
     * Send a push notification to a single FCM token.
     */
    void sendPush(String token, String title, String body);

    /**
     * Send a notification to all devices of a user:
     * 1. Save to notifications table.
     * 2. Look up all FCM tokens for the user.
     * 3. Send push to each token.
     */
    void sendNotificationToUser(Long userId, String title, String body);
}
