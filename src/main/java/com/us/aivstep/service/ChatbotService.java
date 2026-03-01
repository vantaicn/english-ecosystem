package com.us.aivstep.service;

import com.us.aivstep.dto.chatbot.ChatResponse;
import com.us.aivstep.dto.chatbot.ConversationResponse;
import java.util.List;
import java.util.UUID;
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
     * @param conversationId        The user id.
     * @param offset       page number.
     * @param limit       The maximum number of recent messages to retrieve.
     * @return A list of {@link ChatResponse} objects representing the chat history.
     */
    List<ChatResponse> getChatHistory(UUID conversationId, Integer offset, Integer limit);

    List<ConversationResponse> getConversation(Long userId, Integer offset, Integer limit);

    SseEmitter handleChatRequest(Long userId, UUID conversationId, String message, String provider, MultipartFile image);

    UUID generateConversation(Long userId);
}