package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.CONVERSATION_NOT_FOUND;

import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.AiChatRequest;
import com.us.aivstep.dto.chatbot.ChatResponse;
import com.us.aivstep.dto.chatbot.ConversationResponse;
import com.us.aivstep.entity.ChatHistory;
import com.us.aivstep.entity.Conversation;
import com.us.aivstep.enums.chatbot.ERole;
import com.us.aivstep.repository.ChatHistoryRepository;
import com.us.aivstep.repository.ConversationRepository;
import com.us.aivstep.service.ChatbotService;
import com.us.aivstep.service.TokenDeductionService;
import com.us.aivstep.service.SettingService;
import java.util.Objects;
import java.util.concurrent.CompletableFuture;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.server.ResponseStatusException;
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
    private final ConversationRepository conversationRepository;
    private final AiServiceClient aiServiceClient;
    private final AiServiceProperties aiProperties;
    private final SettingService settingService;
    private final TokenDeductionService tokenDeductionService;

    private final ExecutorService executorService = Executors.newCachedThreadPool();

    private static final String UPLOAD_DIR = "uploads/chat/user/";

    public List<ChatResponse> getChatHistory(UUID conversationId, Integer offset, Integer limit) {
        return chatHistoryRepository.getChatHistories(conversationId, PageRequest.of(offset, limit)).stream()
            .map(ChatResponse::fromChatHistory)
            .collect(Collectors.toList());
    }

    @Override
    public List<ConversationResponse> getConversation(Long userId, Integer offset, Integer limit) {
        return conversationRepository.findByUserId(userId, PageRequest.of(offset, limit))
            .stream()
            .map(ConversationResponse::fromConversation)
            .toList();
    }

    public SseEmitter handleChatRequest(Long userId, UUID conversationId, String message, String provider, MultipartFile image) {
        // Deduct tokens before streaming (on main thread so 402 propagates correctly)
        tokenDeductionService.deductTokens("chatbot");

        SseEmitter emitter = new SseEmitter(180000L);

        // 1. Xử lý logic Conversation ID
        if (conversationId == null) {
            conversationId = generateConversation(userId);
            log.info("Created new conversation with ID: {} for User: {}", conversationId, userId);
        }

        final UUID finalConversationId = conversationId;

        String savedImagePath = null;
        String base64Image = null;
        String mimeType = null;

        if (image != null && !image.isEmpty()) {
            try {
                String fileName = UUID.randomUUID() + "." + getExtension(image.getOriginalFilename());
                Path uploadPath = Paths.get(UPLOAD_DIR, String.valueOf(finalConversationId));

                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }

                Path filePath = uploadPath.resolve(fileName);
                Files.copy(image.getInputStream(), filePath);

                savedImagePath = filePath.toString();

                byte[] fileContent = Files.readAllBytes(filePath);
                base64Image = Base64.getEncoder().encodeToString(fileContent);
                mimeType = image.getContentType();

            } catch (IOException e) {
                log.error("Failed to save/process image", e);
                emitter.completeWithError(new RuntimeException("Image processing failed"));
                return emitter;
            }
        }

        final String finalBase64 = base64Image;
        final String finalMime = mimeType;
        final String finalImagePath = savedImagePath;

        List<ChatHistory> histories = chatHistoryRepository.getChatHistories(finalConversationId, PageRequest.of(0, 10)).stream().toList();
        String formattedHistory = formatChatHistory(histories);

        // 2. Sinh title cho conversation mới (khi chưa có lịch sử chat)
        if (histories.isEmpty()) {
            CompletableFuture.runAsync(() -> {
                try {
                    Conversation conversation = conversationRepository.findById(finalConversationId)
                        .orElseThrow(() -> new ResponseStatusException(HttpStatus.BAD_REQUEST, CONVERSATION_NOT_FOUND));

                    String title = aiServiceClient.geneTitleConversation(message);
                    conversation.setTitle(title);
                    conversationRepository.save(conversation);
                } catch (Exception e) {
                    log.error("Failed to generate title asynchronously for Conversation ID: {}", finalConversationId, e);
                }
            });
        }

        // 3. Lưu lịch sử chat của User
        ChatHistory userChat = ChatHistory.builder()
            .conversationId(finalConversationId)
            .role(ERole.USER)
            .message(message)
            .imagePath(finalImagePath)
            .createdAt(LocalDateTime.now())
            .build();
        chatHistoryRepository.save(userChat);

        // 4. Gọi AI Service lấy luồng phản hồi
        executorService.submit(() -> {
            try {
                String resolvedProvider = provider;
                if (resolvedProvider == null || resolvedProvider.isBlank()) {
                    try {
                        resolvedProvider = settingService.getFeatureModelConfig("chatbot").getDefaultModel();
                    } catch (Exception ex) {
                        log.warn("Could not load chatbot config from DB, falling back to properties: {}", ex.getMessage());
                        resolvedProvider = aiProperties.getDefaultProvider();
                    }
                }
                AiChatRequest request = AiChatRequest.builder()
                    .provider(resolvedProvider)
                    .temperature(0.3)
                    .maxTokens(1024)
                    .conversationId(finalConversationId)
                    .question(message)
                    .chatHistory(formattedHistory)
                    .imageBase64(finalBase64)
                    .imageMimeType(finalMime)
                    .stream(true)
                    .build();

                aiServiceClient.streamChat(request, emitter, (fullText, tokenUsage) -> {
                    ChatHistory aiChat = ChatHistory.builder()
                        .conversationId(finalConversationId)
                        .role(ERole.AI)
                        .message(fullText)
                        .createdAt(LocalDateTime.now())
                        .promptTokens(tokenUsage.getPromptTokens())
                        .completionTokens(tokenUsage.getCompletionTokens())
                        .build();

                    chatHistoryRepository.save(aiChat);
                    log.info("Chat completed. Conversation Id: {}, Tokens Used: {}", finalConversationId, tokenUsage.getTotalTokens());
                });

            } catch (Exception e) {
                log.error("Error in AI processing thread for Conversation ID: {}", finalConversationId, e);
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

    public UUID generateConversation(Long userId) {
        UUID id = UUID.randomUUID();
        Conversation conversation = new Conversation();
        conversation.setId(id);
        conversation.setUserId(userId);
        conversation.setCreatedAt(LocalDateTime.now());
        conversation.setTitle("Cuộc hội thoại mới");
        conversationRepository.save(conversation);

        return id;
    }
}
