package com.us.aivstep.dto.analytics.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Statistics for a single category with score-based metrics.
 * Used for score-based exercises (pronunciation).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CategoryScoreStat {
    private String name;
    private int totalAttempts;
    private double averageScore;
    private double bestScore;
}
