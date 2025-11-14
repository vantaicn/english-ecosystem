package com.us.aivstep.configs;

import com.us.aivstep.repository.UserRepository;
import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.server.ServerHttpRequest;
import org.springframework.http.server.ServerHttpResponse;
import org.springframework.http.server.ServletServerHttpRequest;
import org.springframework.stereotype.Component;
import org.springframework.web.socket.WebSocketHandler;
import org.springframework.web.socket.server.HandshakeInterceptor;

@Component
public class NotificationHandshakeInterceptor implements HandshakeInterceptor {

    private static final Logger logger = LoggerFactory.getLogger(NotificationHandshakeInterceptor.class);

    private final JwtUtil jwtUtil;
    private final UserRepository userRepository;

    @Autowired
    public NotificationHandshakeInterceptor(JwtUtil jwtUtil, UserRepository userRepository) {
        this.jwtUtil = jwtUtil;
        this.userRepository = userRepository;
    }

    @Override
    public boolean beforeHandshake(ServerHttpRequest request, ServerHttpResponse response,
                                   WebSocketHandler wsHandler, Map<String, Object> attributes) throws Exception {
        if (request instanceof ServletServerHttpRequest) {
            ServletServerHttpRequest servletRequest = (ServletServerHttpRequest) request;
            HttpServletRequest httpRequest = servletRequest.getServletRequest();

            try {
                // Extract token from query parameter or Authorization header
                String token = extractToken(httpRequest);

                if (token != null && !token.isEmpty()) {
                    // Parse JWT token to get username
                    Claims claims = jwtUtil.parseToken(token);
                    String username = claims.getSubject();

                    // Get userId from username
                    Long userId = userRepository.findByUsername(username)
                        .map(user -> user.getId())
                        .orElse(null);

                    if (userId != null) {
                        attributes.put("userId", userId);
                        logger.info("WebSocket handshake for user: {} (username: {})", userId, username);
                        return true;
                    } else {
                        logger.warn("WebSocket handshake failed: user not found for username: {}", username);
                        return false;
                    }
                } else {
                    logger.warn("WebSocket handshake failed: token not found");
                    return false;
                }
            } catch (Exception e) {
                logger.error("Error during WebSocket handshake: {}", e.getMessage());
                return false;
            }
        }
        return false;
    }

    @Override
    public void afterHandshake(ServerHttpRequest request, ServerHttpResponse response,
                               WebSocketHandler wsHandler, Exception exception) {
        // Post-handshake logic if needed
        if (exception != null) {
            logger.error("WebSocket handshake error: {}", exception.getMessage());
        }
    }

    /**
     * Extract JWT token from request (query parameter or Authorization header).
     */
    private String extractToken(HttpServletRequest request) {
        // Try query parameter first
        String token = request.getParameter("token");
        if (token != null && !token.isEmpty()) {
            return token;
        }

        // Try Authorization header
        String authHeader = request.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            return authHeader.substring(7);
        }

        return null;
    }
}

