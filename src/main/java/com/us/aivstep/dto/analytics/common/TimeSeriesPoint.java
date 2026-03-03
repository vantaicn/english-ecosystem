package com.us.aivstep.dto.analytics.common;

import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * A single data point in a time-series for accuracy-based metrics.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TimeSeriesPoint {
    private LocalDate date;
    private double accuracyRate;
    private int totalAttempts;
}
