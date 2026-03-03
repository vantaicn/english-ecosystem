package com.us.aivstep.dto.analytics;

import com.us.aivstep.dto.analytics.common.CategoryStat;
import com.us.aivstep.dto.analytics.common.TimeSeriesPoint;
import com.us.aivstep.dto.analytics.common.WeakStrongAreaItem;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Comprehensive statistics for listening exercises (not VSTEP listening, but standalone exercises).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ListeningExerciseStats {
    private int totalAttempts;
    private int correctCount;
    private int incorrectCount;
    private double accuracyRate;

    /** Breakdown by difficulty level (EASY, MEDIUM, HARD) */
    private List<CategoryStat> byLevel;

    /** Breakdown by question type (FILL_IN_THE_BLANK, DICTATION) */
    private List<CategoryStat> byQuestionType;

    /** Breakdown by topic */
    private List<CategoryStat> byTopic;

    /** Areas where accuracy < 50% */
    private List<WeakStrongAreaItem> weakAreas;

    /** Areas where accuracy >= 80% */
    private List<WeakStrongAreaItem> strongAreas;

    /** Weekly accuracy trend over time */
    private List<TimeSeriesPoint> progressOverTime;
}
