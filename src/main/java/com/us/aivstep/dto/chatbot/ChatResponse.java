package com.us.aivstep.dto.chatbot;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.ChatHistory;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ChatResponse {
    Long id;

    String role;

    String message;

    @JsonProperty("image_path")
    String imagePath;

    @JsonProperty("created_at")
    LocalDateTime createdAt;

    public ChatResponse(String name, String message, LocalDateTime createdAt) {
    }

    public static ChatResponse fromChatHistory(ChatHistory chatHistory) {
        return ChatResponse.builder()
            .id(chatHistory.getId())
            .role(chatHistory.getRole().name())
            .message(chatHistory.getMessage())
            .imagePath(chatHistory.getImagePath())
            .createdAt(chatHistory.getCreatedAt())
            .build();
    }
}
