package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.UUID;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class AiChatRequest {
    private String provider;
    private Double temperature;

    @JsonProperty("max_tokens")
    private Integer maxTokens;

    private String question;

    @JsonProperty("conversation_id")
    private UUID conversationId;

    @JsonProperty("chat_history")
    private String chatHistory;

    @JsonProperty("image_base64")
    private String imageBase64;

    @JsonProperty("image_mime_type")
    private String imageMimeType;

    private boolean stream;
}