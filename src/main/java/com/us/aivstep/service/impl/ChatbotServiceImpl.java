package com.us.aivstep.service.impl;

import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.AiChatRequest;
import com.us.aivstep.dto.chatbot.ChatResponse;
import com.us.aivstep.entity.ChatHistory;
import com.us.aivstep.enums.chatbot.ERole;
import com.us.aivstep.repository.ChatHistoryRepository;
import com.us.aivstep.service.ChatbotService;
import java.util.Objects;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.Base64;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class ChatbotServiceImpl implements ChatbotService {
    private final ChatHistoryRepository chatHistoryRepository;
    private final AiServiceClient aiServiceClient;
    private final AiServiceProperties aiProperties;

    private final ExecutorService executorService = Executors.newCachedThreadPool();

    private static final String UPLOAD_DIR = "uploads/chat/user/";

    public List<ChatResponse> getChatHistory(Long userId, Integer limit) {
        return chatHistoryRepository.getChatHistories(userId, limit).stream()
            .map(h -> new ChatResponse(h.getRole().name(), h.getMessage(), h.getCreatedAt()))
            .collect(Collectors.toList());
    }

    public SseEmitter handleChatRequest(Long userId, String message, String provider, MultipartFile image) {
        SseEmitter emitter = new SseEmitter(180000L);

        ChatHistory userChat = ChatHistory.builder()
            .userId(userId)
            .role(ERole.USER)
            .message(message)
            .createdAt(LocalDateTime.now())
            .build();

        String savedImagePath = null;
        String base64Image = null;
        String mimeType = null;

        // 2. Xử lý File ảnh (nếu có)
        if (image != null && !image.isEmpty()) {
            try {
                String fileName = UUID.randomUUID() + "." + getExtension(image.getOriginalFilename());
                Path uploadPath = Paths.get(UPLOAD_DIR, String.valueOf(userId));

                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }

                Path filePath = uploadPath.resolve(fileName);
                Files.copy(image.getInputStream(), filePath);

                savedImagePath = filePath.toString();
                userChat.setImagePath(savedImagePath);

                byte[] fileContent = Files.readAllBytes(filePath);
                base64Image = Base64.getEncoder().encodeToString(fileContent);
                mimeType = image.getContentType();

            } catch (IOException e) {
                log.error("Failed to save/process image", e);
                emitter.completeWithError(new RuntimeException("Image processing failed"));
                return emitter;
            }
        }

        chatHistoryRepository.save(userChat);

        List<ChatHistory> histories = chatHistoryRepository.getChatHistories(userId, 10);
        String formattedHistory = formatChatHistory(histories);

        String finalBase64 = base64Image;
        String finalMime = mimeType;

        executorService.submit(() -> {
            try {
                AiChatRequest request = AiChatRequest.builder()
                    .provider(Objects.isNull(provider) ? aiProperties.getDefaultProvider() : provider)
                    .temperature(0.3)
                    .maxTokens(1024)
                    .userId("user_" + userId)
                    .question(message)
                    .chatHistory(formattedHistory)
                    .imageBase64(finalBase64)
                    .imageMimeType(finalMime)
                    .stream(true)
                    .build();

                aiServiceClient.streamChat(request, emitter, (fullText, tokenUsage) -> {

                    ChatHistory aiChat = ChatHistory.builder()
                        .userId(userId)
                        .role(ERole.AI)
                        .message(fullText)
                        .createdAt(LocalDateTime.now())
                        .promptTokens(tokenUsage.getPromptTokens())
                        .completionTokens(tokenUsage.getCompletionTokens())
                        .totalTokens(tokenUsage.getTotalTokens())
                        .build();

                    chatHistoryRepository.save(aiChat);

                    log.info("Chat completed. User: {}, Tokens Used: {}", userId, tokenUsage.getTotalTokens());
                });

            } catch (Exception e) {
                log.error("Error in AI processing thread", e);
                emitter.completeWithError(e);
            }
        });

        return emitter;
    }

    private String getExtension(String filename) {
        if (filename == null) return "png";
        int i = filename.lastIndexOf('.');
        return i > 0 ? filename.substring(i + 1) : "png";
    }

    private String formatChatHistory(List<ChatHistory> histories) {
        StringBuilder sb = new StringBuilder();
        for (ChatHistory h : histories) {
            String roleName = h.getRole() == ERole.USER ? "User" : "AI";
            sb.append(roleName).append(": ").append(h.getMessage()).append("\n");
        }
        return sb.toString();
    }
}
