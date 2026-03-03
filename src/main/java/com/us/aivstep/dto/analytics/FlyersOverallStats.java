package com.us.aivstep.dto.analytics;

import com.us.aivstep.dto.analytics.common.CategoryScoreStat;
import com.us.aivstep.dto.analytics.common.FrequencyItem;
import com.us.aivstep.dto.analytics.common.ScoreHistoryPoint;
import com.us.aivstep.dto.analytics.common.WeakStrongAreaItem;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Overall Flyers exam statistics, containing per-skill breakdowns.
 * Note: Flyers uses "Shields" (0-5) instead of a 0-10 score.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyersOverallStats {
    private int totalFullTestsTaken;
    private Double averageTotalShields; // Max 15 (5L + 5RW + 5S)
    private Double bestTotalShields;

    private FlyersListeningStats listening;
    private FlyersReadingWritingStats readingWriting;
    private FlyersSpeakingStats speaking;

    // ======================== Listening ========================
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class FlyersListeningStats {
        private int totalSectionAttempts;
        private Double averageShields;
        private Double bestShields;
        private List<ScoreHistoryPoint> scoreHistory;

        /** Average shields per part (Part 1 to 5) */
        private List<CategoryScoreStat> byPart;

        private List<WeakStrongAreaItem> weakAreas;
        private List<WeakStrongAreaItem> strongAreas;
    }

    // ======================== Reading & Writing ========================
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class FlyersReadingWritingStats {
        private int totalSectionAttempts;
        private Double averageShields;
        private Double bestShields;
        private List<ScoreHistoryPoint> scoreHistory;

        /** Average shields per part (Part 1 to 7) */
        private List<CategoryScoreStat> byPart;

        private List<WeakStrongAreaItem> weakAreas;
        private List<WeakStrongAreaItem> strongAreas;
    }

    // ======================== Speaking ========================
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class FlyersSpeakingStats {
        private int totalSectionAttempts;
        private Double averageShields;
        private Double bestShields;
        private List<ScoreHistoryPoint> scoreHistory;

        /** Average shields per part */
        private List<CategoryScoreStat> byPart;

        // Note: Currently Flyers AI evaluation may not break down by strict criteria like VSTEP,
        // but it does provide overall feedback/review JSON that can be parsed for strengths/weaknesses.
        
        /** Most common strengths parsed from AI review JSON */
        private List<FrequencyItem> commonStrengths;

        /** Most common improvements parsed from AI review JSON */
        private List<FrequencyItem> commonImprovements;
    }
}
