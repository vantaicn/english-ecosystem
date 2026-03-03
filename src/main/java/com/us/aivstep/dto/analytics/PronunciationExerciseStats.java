package com.us.aivstep.dto.analytics;

import com.us.aivstep.dto.analytics.common.CategoryScoreStat;
import com.us.aivstep.dto.analytics.common.TimeSeriesScorePoint;
import com.us.aivstep.dto.analytics.common.WeakStrongAreaItem;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Comprehensive statistics for pronunciation exercises.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PronunciationExerciseStats {
    private int totalAttempts;
    private double averageScore;

    /** Breakdown by difficulty level (EASY, MEDIUM, HARD) */
    private List<CategoryScoreStat> byLevel;

    /** Breakdown by type (WORD, SENTENCE, PARAGRAPH) */
    private List<CategoryScoreStat> byType;

    /** Breakdown by topic */
    private List<CategoryScoreStat> byTopic;

    /** Areas where avg score < 50 */
    private List<WeakStrongAreaItem> weakAreas;

    /** Areas where avg score >= 80 */
    private List<WeakStrongAreaItem> strongAreas;

    /** Weekly score trend over time */
    private List<TimeSeriesScorePoint> progressOverTime;
}
