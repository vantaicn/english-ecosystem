package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.ETestLabel;
import io.swagger.v3.oas.annotations.media.Schema;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer test detail response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer test detail response")
public class FlyerTestDetailResponse {
    
    @Schema(description = "Test ID", example = "1")
    private Long id;
    
    @Schema(description = "Test name", example = "Flyer Practice Test 1")
    private String name;
    
    @JsonProperty("test_label")
    @Schema(description = "Test label", example = "FLYER")
    private ETestLabel testLabel;
    
    @JsonProperty("attempt_count")
    @Schema(description = "Total number of attempts", example = "150")
    private Integer attemptCount;
    
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "Section summaries")
    private List<FlyerSectionSummary> sections;
    
    @JsonProperty("user_histories")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "User's completion history for this test")
    private List<FlyerTestHistorySummary> userHistories;
}

