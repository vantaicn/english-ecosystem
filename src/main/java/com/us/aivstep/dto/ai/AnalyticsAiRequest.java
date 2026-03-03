package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.dto.analytics.UserAnalyticsResponse;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for analytics AI analysis.
 * Sent to AI microservice endpoint: POST /v1/analytics/analyze
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AnalyticsAiRequest {

    @JsonProperty("provider")
    private String provider;

    @JsonProperty("temperature")
    private Double temperature;

    @JsonProperty("exam_type")
    private String examType; // "VSTEP" or "FLYER"

    @JsonProperty("analytics_data")
    private UserAnalyticsResponse analyticsData;
}
