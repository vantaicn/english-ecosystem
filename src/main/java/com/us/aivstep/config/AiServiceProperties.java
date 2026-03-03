package com.us.aivstep.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

/**
 * Configuration properties for AI service integration.
 */
@Configuration
@ConfigurationProperties(prefix = "ai-service")
@Data
public class AiServiceProperties {
    
    /**
     * Base URL of the AI service API.
     */
    private String baseUrl;
    
    /**
     * Endpoint path for writing assessment.
     */
    private String writingAssessmentEndpoint;
    
    /**
     * Endpoint path for speaking assessment.
     */
    private String speakingAssessmentEndpoint;
    
    /**
     * Endpoint path for Flyer writing assessment (Part 7 - Creative Writing).
     */
    private String flyerWritingAssessmentEndpoint;
    
    /**
     * Default AI provider (e.g., "gemini@gemma-3-27b-it").
     */
    private String defaultProvider;
    
    /**
     * Default temperature for AI model.
     */
    private Double defaultTemperature;

    private String chatAiEndpoint;

    private String geneConversationEndpoint;

    /**
     * Endpoint path for vocabulary translation.
     */
    private String translationEndpoint;

    /**
     * Endpoint path for grammar analysis (highlighted text in passage context).
     */
    private String grammarAnalyzeEndpoint;

    /**
     * Endpoint path for grammar enrich (add 2 examples + detailed AI explanation).
     */
    private String grammarEnrichEndpoint;

    /**
     * Endpoint path for grammar exercise explain (AI giải thích bài tập ngữ pháp).
     */
    private String grammarExerciseExplainEndpoint;

    /**
     * Endpoint path for Flyer speaking part 1 assessment.
     */
    private String flyerSpeakingPart1Endpoint;

    /**
     * Endpoint path for Flyer speaking part 2 assessment.
     */
    private String flyerSpeakingPart2Endpoint;

    /**
     * Endpoint path for Flyer speaking part 3 assessment.
     */
    private String flyerSpeakingPart3Endpoint;

    /**
     * Endpoint path for Flyer speaking part 4 assessment.
     */
    private String flyerSpeakingPart4Endpoint;

    /**
     * Endpoint path for Flyer speaking final report generation.
     */
    private String flyerSpeakingReportEndpoint;

    /**
     * Request timeout in seconds.
     */
    private Integer timeoutSeconds;
    
    /**
     * Endpoint path for analytics AI analysis.
     */
    private String analyticsAnalysisEndpoint;

    /**
     * Base URL for storage/uploads (used to convert relative image paths to full URLs).
     */
    private String storageBaseUrl;

    /**
     * Endpoint path for AI content moderation of forum posts.
     */
    private String contentModerationEndpoint;
}
