package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.ETestStatus;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for user's VSTEP test history summary.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestHistorySummary {
    
    private Long id;
    
    @JsonProperty("start_time")
    private LocalDateTime startTime;
    
    @JsonProperty("end_time")
    private LocalDateTime endTime;
    
    private BigDecimal score;
    
    private ETestStatus status;
    
    @JsonProperty("section_scores")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    private List<SectionScoreSummary> sectionScores;
}
