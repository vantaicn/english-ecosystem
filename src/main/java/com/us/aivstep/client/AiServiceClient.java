package com.us.aivstep.client;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.AiChatRequest;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentRequest;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentResponse;
import com.us.aivstep.dto.ai.SpeakingAssessmentRequest;
import com.us.aivstep.dto.ai.SpeakingAssessmentResponse;
import com.us.aivstep.dto.ai.TokenUsageDTO;
import com.us.aivstep.dto.ai.GrammarAnalyzeRequest;
import com.us.aivstep.dto.ai.GrammarAnalyzeResponse;
import com.us.aivstep.dto.ai.TranslationRequest;
import com.us.aivstep.dto.ai.TranslationResponse;
import com.us.aivstep.dto.ai.WritingAssessmentRequest;
import com.us.aivstep.dto.ai.WritingAssessmentResponse;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.HttpMethod;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestTemplate;

/**
 * Client for interacting with AI service API.
 * Handles writing assessment requests to external AI service.
 */
@Component
@RequiredArgsConstructor
@Slf4j
public class AiServiceClient {
    
    private final RestTemplate restTemplate;
    private final AiServiceProperties aiServiceProperties;
    
    public WritingAssessmentResponse assessWriting(WritingAssessmentRequest request) {
        String url = aiServiceProperties.getBaseUrl() 
            + aiServiceProperties.getWritingAssessmentEndpoint();
        
        log.info("Calling AI service for writing assessment: url={}, provider={}", 
            url, request.getProvider());
        
        try {
            // Set up headers
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            
            HttpEntity<WritingAssessmentRequest> requestEntity = 
                new HttpEntity<>(request, headers);
            
            // Make the API call
            ResponseEntity<WritingAssessmentResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                WritingAssessmentResponse.class
            );
            
            WritingAssessmentResponse responseBody = response.getBody();
            
            if (responseBody == null) {
                log.error("AI service returned null response body");
                throw new AiServiceException("AI service returned empty response");
            }
            
            log.info("AI service assessment successful: overall_score={}, band_level={}", 
                responseBody.getOverallScore(), responseBody.getOverallBandLevel());
            
            return responseBody;
            
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service client error: " + e.getMessage(), e);
            
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service server error: " + e.getMessage(), e);
            
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException(
                "Unable to connect to AI service: " + e.getMessage(), e);
            
        } catch (Exception e) {
            log.error("Unexpected error calling AI service", e);
            throw new AiServiceException(
                "Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }
    
    public SpeakingAssessmentResponse assessSpeaking(SpeakingAssessmentRequest request) {
        String url = aiServiceProperties.getBaseUrl() 
            + aiServiceProperties.getSpeakingAssessmentEndpoint();
        
        log.info("Calling AI service for speaking assessment: url={}, provider={}, parts={}", 
            url, request.getProvider(), request.getPartsData().size());
        
        try {
            // Set up headers
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            
            HttpEntity<SpeakingAssessmentRequest> requestEntity = 
                new HttpEntity<>(request, headers);
            
            // Make the API call
            ResponseEntity<SpeakingAssessmentResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                SpeakingAssessmentResponse.class
            );
            
            SpeakingAssessmentResponse responseBody = response.getBody();
            
            if (responseBody == null) {
                log.error("AI service returned null response body");
                throw new AiServiceException("AI service returned empty response");
            }
            
            log.info("AI service speaking assessment successful: final_score={}, band_level={}", 
                responseBody.getFinalScore(), responseBody.getBandLevel());
            
            return responseBody;
            
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service client error: " + e.getMessage(), e);
            
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service server error: " + e.getMessage(), e);
            
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException(
                "Unable to connect to AI service: " + e.getMessage(), e);
            
        } catch (Exception e) {
            log.error("Unexpected error calling AI service", e);
            throw new AiServiceException(
                "Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }

    /**
     * Call AI Chat API with Streaming (SSE).
     * * @param requestPayload Dữ liệu gửi đi
     * @param emitter SSE Emitter để đẩy data về frontend
     * @param callback Hàm callback để xử lý full response sau khi stream xong (để lưu DB)
     */
    public void streamChat(AiChatRequest requestPayload, SseEmitter emitter, StreamCallback callback) {
        String url =aiServiceProperties.getBaseUrl() + aiServiceProperties.getChatAiEndpoint();
        ObjectMapper mapper = new ObjectMapper();

        try {
            restTemplate.execute(
                url,
                HttpMethod.POST,
                request -> {
                    request.getHeaders().setContentType(MediaType.APPLICATION_JSON);
                    request.getHeaders().set("Accept", "text/event-stream");
                    mapper.writeValue(request.getBody(), requestPayload);
                },
                response -> {
                    try (BufferedReader reader = new BufferedReader(
                        new InputStreamReader(response.getBody(), StandardCharsets.UTF_8))) {

                        String line;
                        StringBuilder fullText = new StringBuilder();
                        // Dùng Atomic để lưu usage vì biến trong lambda phải final
                        TokenUsageDTO finalUsage = new TokenUsageDTO(0, 0, 0);

                        while ((line = reader.readLine()) != null) {
                            if (line.isEmpty()) continue;

                            // 1. Lấy phần JSON sau "data: "
                            if (line.startsWith("data:")) {
                                String jsonStr = line.substring(5).trim();

                                if ("[DONE]".equals(jsonStr)) break; // Kết thúc stream

                                try {
                                    JsonNode node = mapper.readTree(jsonStr);
                                    String type = node.path("type").asText();

                                    if ("content".equals(type)) {
                                        // 2. Nếu là nội dung: Gửi cho Frontend hiển thị ngay
                                        String content = node.path("data").asText();
                                        emitter.send(content);
                                        fullText.append(content); // Gom lại để lưu DB

                                    } else if ("usage".equals(type)) {
                                        // 3. Nếu là usage: Lưu lại, KHÔNG gửi cho user (backend only)
                                        JsonNode usageNode = node.path("data");
                                        finalUsage.setTotalTokens(usageNode.path("total_tokens").asInt());
                                        finalUsage.setPromptTokens(usageNode.path("prompt_tokens").asInt());
                                        finalUsage.setCompletionTokens(usageNode.path("completion_tokens").asInt());
                                    }
                                } catch (Exception e) {
                                    log.warn("Parse stream error: {}", e.getMessage());
                                }
                            }
                        }

                        // 4. Stream xong -> Gọi callback để lưu DB
                        callback.onComplete(fullText.toString(), finalUsage);
                        emitter.complete();
                    }
                    return null;
                }
            );
        } catch (Exception e) {
            log.error("Stream error", e);
            emitter.completeWithError(e);
        }
    }

    public interface StreamCallback {
        void onComplete(String fullResponse, TokenUsageDTO usage);
    }

    /**
     * Assess Flyer writing (Part 7 - Creative Writing) using AI service.
     * Designed for young learners at A2 level.
     */
    public FlyerWritingAssessmentResponse assessFlyerWriting(FlyerWritingAssessmentRequest request) {
        String url = aiServiceProperties.getBaseUrl() 
            + aiServiceProperties.getFlyerWritingAssessmentEndpoint();
        
        log.info("Calling AI service for Flyer writing assessment: url={}, provider={}, wordCount={}", 
            url, request.getProvider(), 
            request.getStudentResponse() != null ? request.getStudentResponse().split("\\s+").length : 0);
        
        try {
            // Set up headers
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            
            HttpEntity<FlyerWritingAssessmentRequest> requestEntity = 
                new HttpEntity<>(request, headers);
            
            // Make the API call
            ResponseEntity<FlyerWritingAssessmentResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                FlyerWritingAssessmentResponse.class
            );
            
            FlyerWritingAssessmentResponse responseBody = response.getBody();
            
            if (responseBody == null) {
                log.error("AI service returned null response body for Flyer writing");
                throw new AiServiceException("AI service returned empty response");
            }
            
            log.info("Flyer writing AI assessment successful: final_score={}, band_level={}", 
                responseBody.getFinalScore(), responseBody.getBandLevel());
            
            return responseBody;
            
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service client error: " + e.getMessage(), e);
            
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", 
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI service server error: " + e.getMessage(), e);
            
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException(
                "Unable to connect to AI service: " + e.getMessage(), e);
            
        } catch (Exception e) {
            log.error("Unexpected error calling AI service for Flyer writing", e);
            throw new AiServiceException(
                "Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }

    /**
     * Translate vocabulary using AI service (context + word → meaning, definition, example, etc.).
     * Provider is taken from ai-service.default-provider in application.yml.
     */
    public TranslationResponse translate(TranslationRequest request) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getTranslationEndpoint();
        String provider = aiServiceProperties.getDefaultProvider();

        Map<String, Object> payload = new HashMap<>();
        payload.put("context", request.getContext());
        payload.put("word", request.getWord());
        payload.put("provider", provider);

        log.info("Calling AI service for translation: url={}, word={}, provider={}",
            url, request.getWord(), provider);

        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Map<String, Object>> requestEntity = new HttpEntity<>(payload, headers);

            ResponseEntity<TranslationResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                TranslationResponse.class
            );

            TranslationResponse responseBody = response.getBody();
            if (responseBody == null) {
                log.error("AI service returned null translation response");
                throw new AiServiceException("AI service returned empty response");
            }
            log.info("Translation successful: word={}, level={}", responseBody.getWord(), responseBody.getLevel());
            return responseBody;

        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}",
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service client error: " + e.getMessage(), e);
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}",
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service server error: " + e.getMessage(), e);
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException("Unable to connect to AI service: " + e.getMessage(), e);
        } catch (Exception e) {
            log.error("Unexpected error calling translation API", e);
            throw new AiServiceException("Unexpected error during translation: " + e.getMessage(), e);
        }
    }

    /**
     * Analyze grammar for highlighted text within full passage context.
     * Provider and temperature are taken from ai-service config (application.yml).
     */
    public GrammarAnalyzeResponse analyzeGrammar(GrammarAnalyzeRequest request) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getGrammarAnalyzeEndpoint();
        String provider = aiServiceProperties.getDefaultProvider();
        Double temperature = aiServiceProperties.getDefaultTemperature() != null
            ? aiServiceProperties.getDefaultTemperature() : 0.3;

        Map<String, Object> payload = new HashMap<>();
        payload.put("highlighted_text", request.getHighlightedText());
        payload.put("full_passage_context", request.getFullPassageContext());
        payload.put("provider", provider);
        payload.put("temperature", temperature);

        log.info("Calling AI service for grammar analyze: url={}, provider={}, temperature={}",
            url, provider, temperature);

        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Map<String, Object>> requestEntity = new HttpEntity<>(payload, headers);

            ResponseEntity<GrammarAnalyzeResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                GrammarAnalyzeResponse.class
            );

            GrammarAnalyzeResponse responseBody = response.getBody();
            if (responseBody == null) {
                log.error("AI service returned null grammar analyze response");
                throw new AiServiceException("AI service returned empty response");
            }
            log.info("Grammar analyze successful: grammars={}", responseBody.getGrammars() != null ? responseBody.getGrammars().size() : 0);
            return responseBody;

        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}",
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service client error: " + e.getMessage(), e);
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}",
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service server error: " + e.getMessage(), e);
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException("Unable to connect to AI service: " + e.getMessage(), e);
        } catch (Exception e) {
            log.error("Unexpected error calling grammar analyze API", e);
            throw new AiServiceException("Unexpected error during grammar analyze: " + e.getMessage(), e);
        }
    }

    /**
     * Custom exception for AI service errors.
     */
    public static class AiServiceException extends RuntimeException {
        public AiServiceException(String message) {
            super(message);
        }
        
        public AiServiceException(String message, Throwable cause) {
            super(message, cause);
        }
    }
}
