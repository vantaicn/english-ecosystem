package com.us.aivstep.websocket;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.entity.Notification;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.socket.CloseStatus;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;
import org.springframework.web.socket.handler.TextWebSocketHandler;

@Component
public class NotificationWebSocketHandler extends TextWebSocketHandler {

    private static final Logger logger = LoggerFactory.getLogger(NotificationWebSocketHandler.class);
    
    // Map to store user sessions: userId -> WebSocketSession
    private final Map<Long, WebSocketSession> userSessions = new ConcurrentHashMap<>();
    
    private final ObjectMapper objectMapper = new ObjectMapper();

    @Override
    public void afterConnectionEstablished(WebSocketSession session) throws Exception {
        // Extract userId from session attributes (set during handshake)
        Long userId = (Long) session.getAttributes().get("userId");
        if (userId != null) {
            userSessions.put(userId, session);
            logger.info("WebSocket connection established for user: {}", userId);
        } else {
            logger.warn("WebSocket connection established without userId");
            session.close(CloseStatus.BAD_DATA);
        }
    }

    @Override
    public void afterConnectionClosed(WebSocketSession session, CloseStatus status) throws Exception {
        Long userId = (Long) session.getAttributes().get("userId");
        if (userId != null) {
            userSessions.remove(userId);
            logger.info("WebSocket connection closed for user: {}", userId);
        }
    }

    @Override
    protected void handleTextMessage(WebSocketSession session, TextMessage message) throws Exception {
        // Handle incoming messages if needed (e.g., ping/pong)
        logger.debug("Received message: {}", message.getPayload());
    }

    /**
     * Send notification to a specific user via WebSocket.
     *
     * @param userId the user ID to send notification to
     * @param notification the notification to send
     */
    public void sendNotificationToUser(Long userId, Notification notification) {
        WebSocketSession session = userSessions.get(userId);
        if (session != null && session.isOpen()) {
            try {
                String jsonMessage = objectMapper.writeValueAsString(notification);
                session.sendMessage(new TextMessage(jsonMessage));
                logger.info("Notification sent to user {}: {}", userId, notification.getId());
            } catch (Exception e) {
                logger.error("Error sending notification to user {}: {}", userId, e.getMessage());
            }
        } else {
            logger.debug("User {} is not connected via WebSocket", userId);
        }
    }

    /**
     * Check if user is connected via WebSocket.
     *
     * @param userId the user ID
     * @return true if user is connected
     */
    public boolean isUserConnected(Long userId) {
        WebSocketSession session = userSessions.get(userId);
        return session != null && session.isOpen();
    }
}

