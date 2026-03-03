package com.us.aivstep.dto.analytics.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Represents a weak or strong area identified from statistics.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WeakStrongAreaItem {
    /** Category type: "grammar", "topic", "level", "questionType", "criteria" */
    private String category;
    /** Name of the specific item, e.g. "Present Tense", "EASY" */
    private String name;
    /** Accuracy rate (0-100) or average score (0-10) depending on context */
    private double score;
    /** Number of attempts for this area */
    private int totalAttempts;
}
