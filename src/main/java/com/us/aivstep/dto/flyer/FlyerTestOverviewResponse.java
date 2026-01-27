package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.ETestLabel;
import io.swagger.v3.oas.annotations.media.Schema;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer test overview in list.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer test overview for list display")
public class FlyerTestOverviewResponse {
    
    @Schema(description = "Test ID", example = "1")
    private Long id;
    
    @Schema(description = "Test name", example = "Flyer Practice Test 1")
    private String name;
    
    @JsonProperty("test_label")
    @Schema(description = "Test label", example = "FLYER")
    private ETestLabel testLabel;
    
    @JsonProperty("attempt_count")
    @Schema(description = "Total number of attempts for this test", example = "150")
    private Integer attemptCount;
    
    @JsonProperty("sections_count")
    @Schema(description = "Number of sections in this test", example = "3")
    private Integer sectionsCount;
    
    @JsonProperty("has_attempted")
    @Schema(description = "Whether current user has completed this test", example = "true")
    private Boolean hasAttempted;
    
    @JsonProperty("highest_score")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "Highest score achieved by current user", example = "85.5")
    private BigDecimal highestScore;
    
    @JsonProperty("last_completed_at")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "Last time current user completed this test")
    private LocalDateTime lastCompletedAt;
}
