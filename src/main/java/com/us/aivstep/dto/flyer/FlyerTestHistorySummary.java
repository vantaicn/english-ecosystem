package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.ETestStatus;
import io.swagger.v3.oas.annotations.media.Schema;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer test history summary.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Summary of a Flyer test attempt")
public class FlyerTestHistorySummary {
    
    @Schema(description = "History ID", example = "1")
    private Long id;
    
    @JsonProperty("start_time")
    @Schema(description = "When the test was started")
    private LocalDateTime startTime;
    
    @JsonProperty("end_time")
    @Schema(description = "When the test was completed")
    private LocalDateTime endTime;
    
    @Schema(description = "Average shields achieved (1-5, Cambridge Flyers scale)", example = "3.5")
    private BigDecimal score;
    
    @Schema(description = "Status of the attempt", example = "COMPLETED")
    private ETestStatus status;
    
    @JsonProperty("section_scores")
    @Schema(description = "Scores for each section")
    private List<FlyerSectionScoreSummary> sectionScores;
}
