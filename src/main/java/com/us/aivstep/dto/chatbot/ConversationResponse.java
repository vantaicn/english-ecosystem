package com.us.aivstep.dto.chatbot;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.Conversation;
import java.time.LocalDateTime;
import java.util.UUID;
import lombok.Builder;
import lombok.Data;

@Builder
@Data
public class ConversationResponse {
    UUID id;

    String title;

    @JsonProperty("created_at")
    LocalDateTime createdAt;

    public static ConversationResponse fromConversation(Conversation conversation) {
        return ConversationResponse.builder()
            .id(conversation.getId())
            .title(conversation.getTitle())
            .createdAt(conversation.getCreatedAt())
            .build();
    }
}
