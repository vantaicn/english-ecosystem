package com.us.aivstep.service;

import com.us.aivstep.dto.chatbot.ChatResponse;
import java.util.List;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

/**
 * Interface defining the business logic contract for Chatbot operations.
 * Handles chat history retrieval and real-time message streaming.
 */
public interface ChatbotService {

    /**
     * Retrieves the chat history for the currently authenticated user.
     *
     * @param id        The user id.
     * @param limit       The maximum number of recent messages to retrieve.
     * @return A list of {@link ChatResponse} objects representing the chat history.
     */
    List<ChatResponse> getChatHistory(Long id, Integer limit);

    SseEmitter handleChatRequest(Long userId, String message, String provider, MultipartFile image);
}