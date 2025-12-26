package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.ETestLabel;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for VSTEP test overview response (without full details).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepTestOverviewResponse {
    
    private Long id;
    
    private String name;
    
    @JsonProperty("test_label")
    private ETestLabel testLabel;
    
    @JsonProperty("attempt_count")
    private Integer attemptCount;
    
    @JsonProperty("sections_count")
    private Integer sectionsCount;
    
    @JsonProperty("has_attempted")
    private Boolean hasAttempted;
    
    @JsonProperty("highest_score")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    private BigDecimal highestScore;
    
    @JsonProperty("last_completed_at")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    private java.time.LocalDateTime lastCompletedAt;
}
