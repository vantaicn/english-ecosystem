package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO from AI microservice for analytics analysis.
 * Mirrors the JSON structure returned by POST /v1/analytics/analyze.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AnalyticsAiResponse {

    private Integer id;

    @JsonProperty("exam_type")
    private String examType;

    @JsonProperty("from_date")
    private LocalDateTime fromDate;

    @JsonProperty("to_date")
    private LocalDateTime toDate;

    @JsonProperty("created_at")
    private LocalDateTime createdAt;

    @JsonProperty("overall_assessment")
    private String overallAssessment;

    @JsonProperty("current_level")
    private String currentLevel;

    @JsonProperty("skill_analyses")
    private Map<String, SkillAnalysis> skillAnalyses;

    @JsonProperty("strengths")
    private List<String> strengths;

    @JsonProperty("weaknesses")
    private List<String> weaknesses;

    @JsonProperty("recommendations")
    private List<String> recommendations;

    @JsonProperty("learning_roadmap")
    private List<RoadmapItem> learningRoadmap;

    @JsonProperty("motivation")
    private String motivation;

    @JsonProperty("provider")
    private String provider;

    @JsonProperty("model")
    private String model;

    @JsonProperty("tokens_used")
    private Integer tokensUsed;
}
