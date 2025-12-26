package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.ETestLabel;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for VSTEP test detail response (with sections).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepTestDetailResponse {
    
    private Long id;
    
    private String name;
    
    @JsonProperty("test_label")
    private ETestLabel testLabel;
    
    @JsonProperty("attempt_count")
    private Integer attemptCount;
    
    @JsonProperty("last_completed_at")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    private java.time.LocalDateTime lastCompletedAt;
    
    @JsonInclude(JsonInclude.Include.NON_NULL)
    private List<VstepSectionSummary> sections;
    
    @JsonProperty("sections_detail")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    private List<VstepSectionDetailResponse> sectionsDetail;
    
    @JsonProperty("user_histories")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    private List<TestHistorySummary> userHistories;
}
