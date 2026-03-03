package com.us.aivstep.dto.analytics.common;

import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * A single data point in a time-series for score-based metrics.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TimeSeriesScorePoint {
    private LocalDate date;
    private double averageScore;
    private int totalAttempts;
}
