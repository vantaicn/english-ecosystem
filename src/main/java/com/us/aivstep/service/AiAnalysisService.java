package com.us.aivstep.service;

import com.us.aivstep.dto.ai.AnalyticsAiResponse;
import java.time.LocalDateTime;
import java.util.List;

/**
 * Service for AI-powered analytics analysis.
 * Takes user statistics and sends to AI for personalized advice.
 */
public interface AiAnalysisService {

    /**
     * Run AI analysis on user's learning statistics.
     * Collects stats, sends to AI microservice, saves result, and returns response.
     */
    AnalyticsAiResponse analyzeAndAdvise(Long userId, LocalDateTime from, LocalDateTime to, String type);

    /**
     * Get history of past AI analyses for a user.
     */
    List<AnalyticsAiResponse> getAnalysisHistory(Long userId, int limit);
}
