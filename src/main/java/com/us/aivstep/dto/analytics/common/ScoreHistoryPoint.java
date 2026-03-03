package com.us.aivstep.dto.analytics.common;

import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * A single score point in exam history timeline.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ScoreHistoryPoint {
    private LocalDateTime date;
    private double score;
    private String testName;
}
