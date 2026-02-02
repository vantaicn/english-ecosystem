package com.us.aivstep.controller;

import com.us.aivstep.dto.chatbot.ChatResponse;
import com.us.aivstep.service.ChatbotService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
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

    @Operation(
        summary = "Get Chat History",
        description = "Retrieves a list of previous messages for a specific user, sorted by time.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Successfully retrieved history",
                content = @Content(schema = @Schema(implementation = ChatResponse.class))),
            @ApiResponse(responseCode = "404", description = "User not found")
        }
    )
    @GetMapping("/")
    public ResponseEntity<List<ChatResponse>> getChatHistory(
        @Parameter(description = "The unique identifier of the user", example = "1")
        @RequestParam("id") Long id,

        @Parameter(description = "Maximum number of records to retrieve", example = "20")
        @RequestParam(name = "limit", defaultValue = "20") Integer limit
    ) {
        List<ChatResponse> history = chatbotService.getChatHistory(id, limit);
        return ResponseEntity.ok(history);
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

        @Parameter(description = "The text prompt or question for the AI", required = true)
        @RequestParam("message") String message,

        @Parameter(description = "Provider for the AI", required = true)
        @RequestParam("provider") String provider,

        @Parameter(description = "Optional image file for visual context")
        @RequestPart(value = "image", required = false) MultipartFile image
    ) {
        return chatbotService.handleChatRequest(userId, message, provider, image);
    }
}