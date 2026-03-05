package com.us.aivstep.service.impl;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.AnalyticsAiRequest;
import com.us.aivstep.dto.ai.AnalyticsAiResponse;
import com.us.aivstep.dto.analytics.UserAnalyticsResponse;
import com.us.aivstep.entity.AiAnalysis;
import com.us.aivstep.enums.vstep.ETestLabel;
import com.us.aivstep.repository.AiAnalysisRepository;
import com.us.aivstep.service.AiAnalysisService;
import com.us.aivstep.service.AnalyticsService;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of AiAnalysisService.
 * Collects analytics stats, sends to AI microservice, saves result, and returns response.
 * Follows same pattern as VSTEP Writing/Speaking assessment.
 */
@Service
@Slf4j
@RequiredArgsConstructor
public class AiAnalysisServiceImpl implements AiAnalysisService {

    private final AnalyticsService analyticsService;
    private final AiServiceClient aiServiceClient;
    private final AiServiceProperties aiServiceProperties;
    private final AiAnalysisRepository aiAnalysisRepository;
    private final ObjectMapper objectMapper;

    @Override
    @Transactional
    public AnalyticsAiResponse analyzeAndAdvise(Long userId, LocalDateTime from, LocalDateTime to, String type) {
        log.info("Starting AI analysis for user {}, from={}, to={}, type={}", userId, from, to, type);

        // 1. Collect analytics data from Phase 1
        UserAnalyticsResponse analyticsData = analyticsService.getFullAnalytics(userId, from, to, type);

        // 2. Build AI request (same pattern as WritingAssessmentRequest)
        AnalyticsAiRequest aiRequest = AnalyticsAiRequest.builder()
            .temperature(aiServiceProperties.getDefaultTemperature())
            .examType(type != null ? type : "VSTEP")
            .analyticsData(analyticsData)
            .build();

        // 3. Call AI microservice with fallback
        log.info("Calling AI service for analytics analysis, user={}", userId);
        AnalyticsAiResponse aiResponse = aiServiceClient.callWithFallback(
            "learning_analytics", provider -> {
                aiRequest.setProvider(provider);
                return aiServiceClient.analyzeAnalytics(aiRequest);
            });

        // 4. Save to database
        try {
            String inputJson = objectMapper.writeValueAsString(analyticsData);
            String responseJson = objectMapper.writeValueAsString(aiResponse);

            String enumString = type != null ? type.toUpperCase() : "VSTEP";
            ETestLabel enumType = ETestLabel.valueOf(enumString);
            
            AiAnalysis analysisRecord = AiAnalysis.builder()
                .userId(userId)
                .examType(enumType)
                .fromDate(from)
                .toDate(to)
                .inputData(inputJson)
                .aiResponse(responseJson)
                .createdAt(LocalDateTime.now())
                .build();

            aiAnalysisRepository.save(analysisRecord);
            log.info("Saved AI analysis record for user {}, id={}", userId, analysisRecord.getId());
            
            aiResponse.setId(analysisRecord.getId());
            aiResponse.setExamType(analysisRecord.getExamType() != null ? analysisRecord.getExamType().name() : null);
            aiResponse.setFromDate(analysisRecord.getFromDate());
            aiResponse.setToDate(analysisRecord.getToDate());
            aiResponse.setCreatedAt(analysisRecord.getCreatedAt());
        } catch (Exception e) {
            log.error("Failed to save AI analysis to database", e);
            // Don't fail the request if DB save fails — still return the AI response
        }

        return aiResponse;
    }

    @Override
    public List<AnalyticsAiResponse> getAnalysisHistory(Long userId, int limit) {
        log.info("Retrieving AI analysis history for user {}, limit={}", userId, limit);

        List<AiAnalysis> records = aiAnalysisRepository.findByUserIdOrderByCreatedAtDesc(
            userId, PageRequest.of(0, limit));

        return records.stream()
            .map(record -> {
                try {
                    AnalyticsAiResponse res = objectMapper.readValue(record.getAiResponse(), AnalyticsAiResponse.class);
                    res.setId(record.getId());
                    res.setExamType(record.getExamType() != null ? record.getExamType().name() : null);
                    res.setFromDate(record.getFromDate());
                    res.setToDate(record.getToDate());
                    res.setCreatedAt(record.getCreatedAt());
                    return res;
                } catch (Exception e) {
                    log.warn("Failed to parse AI analysis response for record id={}", record.getId(), e);
                    return null;
                }
            })
            .filter(r -> r != null)
            .collect(Collectors.toList());
    }
}
