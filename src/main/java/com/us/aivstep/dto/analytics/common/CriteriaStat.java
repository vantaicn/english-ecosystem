package com.us.aivstep.dto.analytics.common;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Statistics for a single AI-evaluated criteria (e.g., "Task Achievement", "Fluency").
 * Used for VSTEP Writing and Speaking analytics.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CriteriaStat {
    private String criteriaName;
    private double averageScore;
    private double bestScore;
    private double latestScore;
    private List<TimeSeriesScorePoint> trend;
}
