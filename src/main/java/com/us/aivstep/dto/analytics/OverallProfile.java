package com.us.aivstep.dto.analytics;

import java.time.LocalDate;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Overall user learning profile — the top-level summary.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OverallProfile {
    /** Total exercises done across all types */
    private int totalExercisesDone;

    /** Total VSTEP full tests taken */
    private int totalVstepTestsTaken;

    /** Average VSTEP overall score */
    private Double averageVstepScore;

    /** Current streak from user profile */
    private int currentStreak;

    /** Longest streak from user profile */
    private int longestStreak;

    /** Number of distinct days with any learning activity */
    private int totalLearningDays;

    /** Activity count by date (for heatmap chart) — key: date, value: number of activities */
    private Map<LocalDate, Integer> learningActivityByDate;

    /**
     * Radar chart data for 4 VSTEP skills.
     * Keys: "Listening", "Reading", "Writing", "Speaking"
     * Values: latest average score (0-10 scale)
     */
    private Map<String, Double> skillRadarChart;
}
