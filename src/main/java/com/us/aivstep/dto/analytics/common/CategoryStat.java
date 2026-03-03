package com.us.aivstep.dto.analytics.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Statistics for a single category (level, question type, topic, grammar structure).
 * Used for accuracy-based exercises (grammar, listening).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CategoryStat {
    private String name;
    private int totalAttempts;
    private int correctCount;
    private double accuracyRate;
}
