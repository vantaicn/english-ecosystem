package com.us.aivstep.client;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.AiChatRequest;
import com.us.aivstep.dto.ai.ContentModerationRequest;
import com.us.aivstep.dto.ai.ContentModerationResponse;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentRequest;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentResponse;
import com.us.aivstep.dto.ai.SpeakingAssessmentRequest;
import com.us.aivstep.dto.ai.SpeakingAssessmentResponse;
import com.us.aivstep.dto.ai.TokenUsageDTO;
import com.us.aivstep.dto.ai.GrammarAnalyzeRequest;
import com.us.aivstep.dto.ai.GrammarAnalyzeResponse;
import com.us.aivstep.dto.grammar.GrammarEnrichRequest;
import com.us.aivstep.dto.grammar.GrammarEnrichResponse;
import com.us.aivstep.dto.exercise.GrammarExerciseExplainRequest;
import com.us.aivstep.dto.exercise.GrammarExerciseExplainResponse;
import com.us.aivstep.dto.ai.TranslationRequest;
import com.us.aivstep.dto.ai.TranslationResponse;
import com.us.aivstep.dto.ai.WritingAssessmentRequest;
import com.us.aivstep.dto.ai.WritingAssessmentResponse;
import com.us.aivstep.dto.ai.AnalyticsAiRequest;
import com.us.aivstep.dto.ai.AnalyticsAiResponse;
import com.us.aivstep.dto.setting.FeatureModelConfig;
import com.us.aivstep.service.SettingService;
import com.us.aivstep.service.TokenDeductionService;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.function.Function;
import org.springframework.http.HttpMethod;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Lazy;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestTemplate;

import com.us.aivstep.dto.ai.flyer_speaking.*;
import java.util.List;

/**
 * Client for interacting with AI service API.
 * Handles writing assessment requests to external AI service.
 */
@Component
@Slf4j
public class AiServiceClient {
    
    private final RestTemplate restTemplate;
    private final AiServiceProperties aiServiceProperties;
    private final SettingService settingService;
    private final TokenDeductionService tokenDeductionService;

    public AiServiceClient(RestTemplate restTemplate, AiServiceProperties aiServiceProperties,
            @Lazy SettingService settingService, TokenDeductionService tokenDeductionService) {
        this.restTemplate = restTemplate;
        this.aiServiceProperties = aiServiceProperties;
        this.settingService = settingService;
        this.tokenDeductionService = tokenDeductionService;
    }

    // ======================== Fallback Logic ========================

    /**
     * Execute an AI call with automatic fallback.
     * Tries defaultModel first; on AiServiceException, retries with fallbackModel.
     *
     * @param featureName the feature name in ai_features_config (e.g. "vstep-writing")
     * @param aiCall function that takes a provider string and returns the result
     * @return the result from either default or fallback call
     */
    public <T> T callWithFallback(String featureName, Function<String, T> aiCall) {
        FeatureModelConfig config = settingService.getFeatureModelConfig(featureName);
        String defaultModel = config.getDefaultModel();
        String fallbackModel = config.getFallbackModel();

        // Deduct tokens before AI call (skips content_moderation and free features)
        tokenDeductionService.deductTokens(featureName);

        try {
            return aiCall.apply(defaultModel);
        } catch (AiServiceException e) {
            if (fallbackModel != null && !fallbackModel.equals(defaultModel)) {
                log.warn("AI call failed with default model '{}' for feature '{}', retrying with fallback '{}': {}",
                    defaultModel, featureName, fallbackModel, e.getMessage());
                return aiCall.apply(fallbackModel);
            }
            throw e;
        }
    }
    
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
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getChatAiEndpoint();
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

    public String geneTitleConversation(String message) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getGeneConversationEndpoint();
        log.info("Calling AI service for generate title conversation: url={}", url);
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);

            Map<String, String> payload = new HashMap<>();
            payload.put("message", message);

            HttpEntity<Map<String, String>> requestEntity = new HttpEntity<>(payload, headers);

            ResponseEntity<Map> response = restTemplate.postForEntity(
                url,
                requestEntity,
                Map.class
            );

            Map<String, Object> responseBody = response.getBody();

            if (responseBody == null || !responseBody.containsKey("title")) {
                log.error("AI service returned null or invalid response body for title generation");
                throw new AiServiceException("AI service returned empty or invalid response");
            }

            String generatedTitle = (String) responseBody.get("title");
            log.info("Title generation AI assessment successful: title={}", generatedTitle);

            return generatedTitle;

        } catch (Exception e) {
            log.error("Unexpected error calling AI service for generating title", e);
            throw new AiServiceException("Unexpected error during AI service call: " + e.getMessage(), e);
        }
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
     * Provider is resolved from DB config for 'translation' feature.
     */
    public TranslationResponse translate(TranslationRequest request) {
        return callWithFallback("translation", provider -> translateWithProvider(request, provider));
    }

    private TranslationResponse translateWithProvider(TranslationRequest request, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getTranslationEndpoint();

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
     * Provider is resolved from DB config for 'grammar_analyze' feature.
     */
    public GrammarAnalyzeResponse analyzeGrammar(GrammarAnalyzeRequest request) {
        return callWithFallback("grammar_analyze", provider -> analyzeGrammarWithProvider(request, provider));
    }

    private GrammarAnalyzeResponse analyzeGrammarWithProvider(GrammarAnalyzeRequest request, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getGrammarAnalyzeEndpoint();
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
     * Enrich a grammar lesson with 2 extra examples and detailed AI explanations.
     * Provider is resolved from DB config for 'grammar_enrich' feature.
     */
    public GrammarEnrichResponse enrichGrammar(GrammarEnrichRequest request) {
        return callWithFallback("grammar_enrich", provider -> enrichGrammarWithProvider(request, provider));
    }

    private GrammarEnrichResponse enrichGrammarWithProvider(GrammarEnrichRequest request, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getGrammarEnrichEndpoint();
        Double temperature = aiServiceProperties.getDefaultTemperature() != null
            ? aiServiceProperties.getDefaultTemperature() : 0.3;

        Map<String, Object> payload = new HashMap<>();
        payload.put("name", request.getName());
        payload.put("content", request.getContent());
        payload.put("example", request.getExample() != null ? request.getExample() : "");
        payload.put("provider", provider);
        payload.put("temperature", temperature);

        log.info("Calling AI service for grammar enrich: url={}, name={}, provider={}",
            url, request.getName(), provider);

        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Map<String, Object>> requestEntity = new HttpEntity<>(payload, headers);

            ResponseEntity<GrammarEnrichResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                GrammarEnrichResponse.class
            );

            GrammarEnrichResponse responseBody = response.getBody();
            if (responseBody == null) {
                log.error("AI service returned null grammar enrich response");
                throw new AiServiceException("AI service returned empty response");
            }
            log.info("Grammar enrich successful: examples={}",
                responseBody.getAdditionalExamples() != null ? responseBody.getAdditionalExamples().size() : 0);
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
            log.error("Unexpected error calling grammar enrich API", e);
            throw new AiServiceException("Unexpected error during grammar enrich: " + e.getMessage(), e);
        }
    }

    /**
     * Explain a grammar exercise in detail via AI: summary, step-by-step explanation,
     * grammar rules applied, and tip. Provider from DB 'grammar_exercise_explain' feature.
     */
    public GrammarExerciseExplainResponse explainGrammarExercise(GrammarExerciseExplainRequest request) {
        return callWithFallback("grammar_exercise_explain", provider -> explainGrammarExerciseWithProvider(request, provider));
    }

    private GrammarExerciseExplainResponse explainGrammarExerciseWithProvider(GrammarExerciseExplainRequest request, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getGrammarExerciseExplainEndpoint();
        Double temperature = aiServiceProperties.getDefaultTemperature() != null
            ? aiServiceProperties.getDefaultTemperature() : 0.3;

        Map<String, Object> payload = new HashMap<>();
        payload.put("question", request.getQuestion());
        payload.put("answer", request.getAnswer() != null ? request.getAnswer() : "");
        payload.put("explanation", request.getExplanation() != null ? request.getExplanation() : "");
        payload.put("provider", provider);
        payload.put("temperature", temperature);

        log.info("Calling AI service for grammar exercise explain: url={}, provider={}", url, provider);

        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Map<String, Object>> requestEntity = new HttpEntity<>(payload, headers);

            ResponseEntity<GrammarExerciseExplainResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                GrammarExerciseExplainResponse.class
            );

            GrammarExerciseExplainResponse responseBody = response.getBody();
            if (responseBody == null) {
                log.error("AI service returned null grammar exercise explain response");
                throw new AiServiceException("AI service returned empty response");
            }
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
            log.error("Unexpected error calling grammar exercise explain API", e);
            throw new AiServiceException("Unexpected error during grammar exercise explain: " + e.getMessage(), e);
        }
    }

    // ==========================================
    // Flyers Speaking Methods (multipart/form-data)
    // ==========================================

    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * Assess Flyers Speaking Part 1: Find the Differences.
     * Sends multipart/form-data: audio (File), expected_differences (JSON text),
     * optionally picture_a/picture_b (File), provider, temperature.
     */
    public Part1Response assessFlyerSpeakingPart1(byte[] audioBytes, String audioFilename,
            List<String> expectedDifferences, byte[] pictureA, byte[] pictureB, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getFlyerSpeakingPart1Endpoint();
        log.info("Calling AI service for Flyers Speaking Part 1: url={}, provider={}", url, provider);

        org.springframework.util.LinkedMultiValueMap<String, Object> body = new org.springframework.util.LinkedMultiValueMap<>();
        body.add("audio", createFileResource(audioBytes, audioFilename));
        try {
            body.add("expected_differences", objectMapper.writeValueAsString(expectedDifferences));
        } catch (Exception e) {
            throw new AiServiceException("Failed to serialize expected_differences", e);
        }
        if (pictureA != null) {
            body.add("picture_a", createFileResource(pictureA, "picture_a.jpg"));
        }
        if (pictureB != null) {
            body.add("picture_b", createFileResource(pictureB, "picture_b.jpg"));
        }
        addProviderAndTemperature(body, provider);

        return callMultipartApi(url, body, Part1Response.class);
    }

    /**
     * Assess Flyers Speaking Part 2: Information Exchange.
     * Sends multipart/form-data: audio (File), event_name (text),
     * questions_to_ask (JSON text), questions_to_answer (JSON text), provider, temperature.
     */
    public Part2Response assessFlyerSpeakingPart2(byte[] audioBytes, String audioFilename,
            String eventName, List<String> questionsToAsk, List<QuestionAnswerPair> questionsToAnswer, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getFlyerSpeakingPart2Endpoint();
        log.info("Calling AI service for Flyers Speaking Part 2: url={}, provider={}", url, provider);

        org.springframework.util.LinkedMultiValueMap<String, Object> body = new org.springframework.util.LinkedMultiValueMap<>();
        body.add("audio", createFileResource(audioBytes, audioFilename));
        body.add("event_name", eventName);
        try {
            body.add("questions_to_ask", objectMapper.writeValueAsString(questionsToAsk));
            body.add("questions_to_answer", objectMapper.writeValueAsString(questionsToAnswer));
        } catch (Exception e) {
            throw new AiServiceException("Failed to serialize questions", e);
        }
        addProviderAndTemperature(body, provider);

        return callMultipartApi(url, body, Part2Response.class);
    }

    /**
     * Assess Flyers Speaking Part 3: Picture Story.
     * Sends multipart/form-data: audio (File), story_title (text),
     * pictures (File[]), provider, temperature.
     */
    public Part3Response assessFlyerSpeakingPart3(byte[] audioBytes, String audioFilename,
            String storyTitle, List<byte[]> pictureImages, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getFlyerSpeakingPart3Endpoint();
        log.info("Calling AI service for Flyers Speaking Part 3: url={}, pictureCount={}, provider={}", url, pictureImages.size(), provider);

        org.springframework.util.LinkedMultiValueMap<String, Object> body = new org.springframework.util.LinkedMultiValueMap<>();
        body.add("audio", createFileResource(audioBytes, audioFilename));
        body.add("story_title", storyTitle);
        // Send each picture as a separate multipart file part named "pictures"
        for (int i = 0; i < pictureImages.size(); i++) {
            if (pictureImages.get(i) != null) {
                body.add("pictures", createFileResource(pictureImages.get(i), "picture_" + (i + 1) + ".jpg"));
            }
        }
        addProviderAndTemperature(body, provider);

        return callMultipartApi(url, body, Part3Response.class);
    }

    /**
     * Assess Flyers Speaking Part 4: Personal Questions.
     * Sends multipart/form-data: audio (File), questions (JSON text), provider, temperature.
     */
    public Part4Response assessFlyerSpeakingPart4(byte[] audioBytes, String audioFilename,
            List<String> questions, String provider) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getFlyerSpeakingPart4Endpoint();
        log.info("Calling AI service for Flyers Speaking Part 4: url={}, provider={}", url, provider);

        org.springframework.util.LinkedMultiValueMap<String, Object> body = new org.springframework.util.LinkedMultiValueMap<>();
        body.add("audio", createFileResource(audioBytes, audioFilename));
        try {
            body.add("questions", objectMapper.writeValueAsString(questions));
        } catch (Exception e) {
            throw new AiServiceException("Failed to serialize questions", e);
        }
        addProviderAndTemperature(body, provider);

        return callMultipartApi(url, body, Part4Response.class);
    }

    /**
     * Generate final speaking report. This endpoint uses JSON (not multipart).
     */
    public FinalReportResponse generateFlyerSpeakingReport(GenerateReportRequest request) {
        String url = aiServiceProperties.getBaseUrl() + aiServiceProperties.getFlyerSpeakingReportEndpoint();
        if (request.getProvider() == null) {
            request.setProvider(aiServiceProperties.getDefaultProvider());
        }
        if (request.getTemperature() == null) {
            request.setTemperature(aiServiceProperties.getDefaultTemperature());
        }
        log.info("Calling AI service for Flyers Speaking Report: url={}", url);
        return callJsonApi(url, request, FinalReportResponse.class);
    }

    /**
     * Analyze user learning analytics using AI service.
     * Sends analytics data to AI for personalized advice, SWOT analysis, and learning roadmap.
     */
    public AnalyticsAiResponse analyzeAnalytics(AnalyticsAiRequest request) {
        String url = aiServiceProperties.getBaseUrl()
            + aiServiceProperties.getAnalyticsAnalysisEndpoint();
        if (request.getProvider() == null) {
            request.setProvider(aiServiceProperties.getDefaultProvider());
        }
        if (request.getTemperature() == null) {
            request.setTemperature(aiServiceProperties.getDefaultTemperature());
        }
        log.info("Calling AI service for analytics analysis: url={}, provider={}",
            url, request.getProvider());
        return callJsonApi(url, request, AnalyticsAiResponse.class);
    }

    // ==========================================
    // Helper Methods
    // ==========================================

    /**
     * Create an HttpEntity wrapping a ByteArrayResource with correct Content-Type for multipart upload.
     * MIME type is auto-detected from filename extension.
     */
    private HttpEntity<org.springframework.core.io.ByteArrayResource> createFileResource(byte[] data, String filename) {
        org.springframework.core.io.ByteArrayResource resource = new org.springframework.core.io.ByteArrayResource(data) {
            @Override
            public String getFilename() {
                return filename;
            }
        };
        HttpHeaders partHeaders = new HttpHeaders();
        partHeaders.setContentType(detectMediaType(filename));
        return new HttpEntity<>(resource, partHeaders);
    }

    /**
     * Detect MediaType from filename extension.
     */
    private MediaType detectMediaType(String filename) {
        if (filename == null) return MediaType.APPLICATION_OCTET_STREAM;
        String lower = filename.toLowerCase();
        if (lower.endsWith(".wav")) return MediaType.parseMediaType("audio/wav");
        if (lower.endsWith(".webm")) return MediaType.parseMediaType("audio/webm");
        if (lower.endsWith(".mp3")) return MediaType.parseMediaType("audio/mpeg");
        if (lower.endsWith(".ogg")) return MediaType.parseMediaType("audio/ogg");
        if (lower.endsWith(".m4a")) return MediaType.parseMediaType("audio/mp4");
        if (lower.endsWith(".aac")) return MediaType.parseMediaType("audio/aac");
        if (lower.endsWith(".3gp") || lower.endsWith(".3gpp")) return MediaType.parseMediaType("audio/3gpp");
        if (lower.endsWith(".amr")) return MediaType.parseMediaType("audio/amr");
        if (lower.endsWith(".jpg") || lower.endsWith(".jpeg")) return MediaType.IMAGE_JPEG;
        if (lower.endsWith(".png")) return MediaType.IMAGE_PNG;
        if (lower.endsWith(".gif")) return MediaType.IMAGE_GIF;
        if (lower.endsWith(".webp")) return MediaType.parseMediaType("image/webp");
        return MediaType.APPLICATION_OCTET_STREAM;
    }

    /**
     * Add provider and temperature to multipart body.
     */
    private void addProviderAndTemperature(org.springframework.util.LinkedMultiValueMap<String, Object> body, String provider) {
        if (provider != null) {
            body.add("provider", provider);
        }
        Double temperature = aiServiceProperties.getDefaultTemperature();
        if (temperature != null) {
            body.add("temperature", String.valueOf(temperature));
        }
    }

    /**
     * Generic helper: POST multipart/form-data and deserialize JSON response.
     */
    private <T> T callMultipartApi(String url, org.springframework.util.MultiValueMap<String, Object> body, Class<T> responseType) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.MULTIPART_FORM_DATA);
            HttpEntity<org.springframework.util.MultiValueMap<String, Object>> requestEntity = new HttpEntity<>(body, headers);

            ResponseEntity<T> response = restTemplate.postForEntity(url, requestEntity, responseType);
            if (response.getBody() == null) {
                throw new AiServiceException("AI service returned empty response");
            }
            return response.getBody();
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service client error: " + e.getMessage(), e);
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service server error: " + e.getMessage(), e);
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException("Unable to connect to AI service: " + e.getMessage(), e);
        } catch (AiServiceException e) {
            throw e;
        } catch (Exception e) {
            log.error("Unexpected error calling AI service", e);
            throw new AiServiceException("Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }

    /**
     * Generic helper: POST JSON body and deserialize response.
     * Used for report generation and other JSON-only endpoints.
     */
    private <T> T callJsonApi(String url, Object requestBody, Class<T> responseType) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Object> requestEntity = new HttpEntity<>(requestBody, headers);

            ResponseEntity<T> response = restTemplate.postForEntity(url, requestEntity, responseType);
            if (response.getBody() == null) {
                throw new AiServiceException("AI service returned empty response");
            }
            return response.getBody();
        } catch (HttpClientErrorException e) {
            log.error("AI service client error (4xx): status={}, body={}", e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service client error: " + e.getMessage(), e);
        } catch (HttpServerErrorException e) {
            log.error("AI service server error (5xx): status={}, body={}", e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException("AI service server error: " + e.getMessage(), e);
        } catch (ResourceAccessException e) {
            log.error("AI service connection failed: {}", e.getMessage(), e);
            throw new AiServiceException("Unable to connect to AI service: " + e.getMessage(), e);
        } catch (AiServiceException e) {
            throw e;
        } catch (Exception e) {
            log.error("Unexpected error calling AI service", e);
            throw new AiServiceException("Unexpected error during AI service call: " + e.getMessage(), e);
        }
    }

    /**
     * Calls AI service for content moderation of a forum post.
     *
     * @param request the content moderation request (postId, title, content)
     * @return ContentModerationResponse with approval decision and criteria details
     */
    public ContentModerationResponse moderateContent(ContentModerationRequest request) {
        String url = aiServiceProperties.getBaseUrl()
            + aiServiceProperties.getContentModerationEndpoint();

        log.info("Calling AI service for content moderation: url={}, postId={}", 
            url, request.getPostId());

        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);

            HttpEntity<ContentModerationRequest> requestEntity =
                new HttpEntity<>(request, headers);

            ResponseEntity<ContentModerationResponse> response = restTemplate.postForEntity(
                url,
                requestEntity,
                ContentModerationResponse.class
            );

            ContentModerationResponse responseBody = response.getBody();

            if (responseBody == null) {
                log.error("AI content moderation returned null response body");
                throw new AiServiceException("AI content moderation returned empty response");
            }

            log.info("AI content moderation result: postId={}, approved={}, passRate={}, mandatoryViolation={}",
                request.getPostId(), responseBody.getApproved(),
                responseBody.getPassRate(), responseBody.getMandatoryViolation());

            return responseBody;

        } catch (HttpClientErrorException e) {
            log.error("AI content moderation client error (4xx): status={}, body={}",
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI content moderation client error: " + e.getMessage(), e);

        } catch (HttpServerErrorException e) {
            log.error("AI content moderation server error (5xx): status={}, body={}",
                e.getStatusCode(), e.getResponseBodyAsString(), e);
            throw new AiServiceException(
                "AI content moderation server error: " + e.getMessage(), e);

        } catch (ResourceAccessException e) {
            log.error("AI content moderation connection failed: {}", e.getMessage(), e);
            throw new AiServiceException(
                "Unable to connect to AI content moderation service: " + e.getMessage(), e);

        } catch (AiServiceException e) {
            throw e;

        } catch (Exception e) {
            log.error("Unexpected error calling AI content moderation", e);
            throw new AiServiceException(
                "Unexpected error during AI content moderation: " + e.getMessage(), e);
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
