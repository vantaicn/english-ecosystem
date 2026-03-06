package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.SETTING_CHATBOT_MODELS_SUCCESS;

import com.us.aivstep.dto.chatbot.ChatResponse;
import com.us.aivstep.dto.chatbot.ConversationResponse;
import com.us.aivstep.service.ChatbotService;
import com.us.aivstep.service.SettingService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

@RestController
@RequestMapping("/api/v1/chat")
@RequiredArgsConstructor
@Tag(name = "Chatbot AI", description = "APIs for managing chat history and AI-powered conversations (Gemini)")
public class ChatbotController {

    private final ChatbotService chatbotService;
    private final SettingService settingService;

    @Operation(
        summary = "Get available models for chatbot",
        description = "Returns a list of available (enabled) AI models for the chatbot feature."
    )
    @GetMapping("/available-models")
    public ResponseEntity<?> getAvailableModels() {
        List<com.us.aivstep.dto.chatbot.ChatbotModelResponse> data = settingService.getChatbotAvailableModels();
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_CHATBOT_MODELS_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(
        summary = "Get message list",
        description = "Returns a list of messages belonging to a specific conversation."
    )
    @GetMapping(params = "conversation_id")
    public ResponseEntity<List<ChatResponse>> getMessages(
        @Parameter(description = "The ID of the conversation", required = true)
        @RequestParam(value = "conversation_id") UUID conversationId,

        @Parameter(description = "The starting position to fetch data (Default: 0)")
        @RequestParam(defaultValue = "0") int offset,

        @Parameter(description = "The maximum number of records to return (Default: 10)")
        @RequestParam(defaultValue = "10") int limit
    ) {
        return ResponseEntity.ok(chatbotService.getChatHistory(conversationId, offset, limit));
    }

    @Operation(
        summary = "Get conversation list",
        description = "Returns a list of conversations for a specific user."
    )
    @GetMapping(params = "id")
    public ResponseEntity<List<ConversationResponse>> getConversations(
        @Parameter(description = "The ID of the user", required = true)
        @RequestParam("id") Long userId,

        @Parameter(description = "The starting position to fetch data (Default: 0)")
        @RequestParam(defaultValue = "0") int offset,

        @Parameter(description = "The maximum number of records to return (Default: 10)")
        @RequestParam(defaultValue = "10") int limit
    ) {
        return ResponseEntity.ok(chatbotService.getConversation(userId, offset, limit));
    }

    @Operation(
        summary = "Send Message (Stream)",
        description = "Sends a text message and an optional image to the AI. Returns a Server-Sent Events (SSE) stream.",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Streaming started",
                content = @Content(mediaType = MediaType.TEXT_EVENT_STREAM_VALUE)
            ),
            @ApiResponse(responseCode = "500", description = "Internal Server Error during AI communication")
        }
    )
    @PostMapping(value = "/", consumes = MediaType.MULTIPART_FORM_DATA_VALUE, produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    public SseEmitter sendMessage(
        @Parameter(description = "The unique identifier of the user", required = true)
        @RequestParam("user_id") Long userId,

        @Parameter(description = "The id of conversation")
        @RequestParam(value = "conversation_id", required = false) UUID conversationId,

        @Parameter(description = "The text prompt or question for the AI", required = true)
        @RequestParam("message") String message,

        @Parameter(description = "Provider for the AI", required = true)
        @RequestParam("provider") String provider,

        @Parameter(description = "Optional image file for visual context")
        @RequestPart(value = "image", required = false) MultipartFile image
    ) {
        return chatbotService.handleChatRequest(userId, conversationId, message, provider, image);
    }
}
