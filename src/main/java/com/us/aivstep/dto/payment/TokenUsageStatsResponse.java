package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for token usage statistics.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TokenUsageStatsResponse {

    /**
     * Số token hiện có trong tài khoản.
     */
    @JsonProperty("current_balance")
    private Integer currentBalance;

    /**
     * Tổng số token đã sử dụng (type = USE).
     */
    @JsonProperty("total_tokens_used")
    private Integer totalTokensUsed;

    /**
     * Thống kê sử dụng token theo từng tính năng.
     */
    @JsonProperty("usage_by_feature")
    private List<FeatureUsage> usageByFeature;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class FeatureUsage {

        @JsonProperty("feature_code")
        private String featureCode;

        @JsonProperty("feature_name")
        private String featureName;

        @JsonProperty("tokens_used")
        private Integer tokensUsed;
    }
}
