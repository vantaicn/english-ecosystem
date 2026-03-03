package com.us.aivstep.dto.analytics;

import com.us.aivstep.dto.analytics.common.CategoryScoreStat;
import com.us.aivstep.dto.analytics.common.CriteriaStat;
import com.us.aivstep.dto.analytics.common.FrequencyItem;
import com.us.aivstep.dto.analytics.common.ScoreHistoryPoint;
import com.us.aivstep.dto.analytics.common.WeakStrongAreaItem;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Overall VSTEP exam statistics, containing per-skill breakdowns.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepOverallStats {
    private int totalFullTestsTaken;
    private Double averageFullTestScore;
    private Double bestFullTestScore;

    private VstepListeningStats listening;
    private VstepReadingStats reading;
    private VstepWritingStats writing;
    private VstepSpeakingStats speaking;

    // ======================== Listening ========================
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class VstepListeningStats {
        private int totalSectionAttempts;
        private Double averageScore;
        private Double bestScore;
        private List<ScoreHistoryPoint> scoreHistory;

        /** Score per part (Part 1, 2, 3) — avgScore & bestScore from upa.score */
        private List<CategoryScoreStat> byPart;

        /** Score by topic (from transcript topics) */
        private List<CategoryScoreStat> byTopic;

        private List<WeakStrongAreaItem> weakAreas;
        private List<WeakStrongAreaItem> strongAreas;
    }

    // ======================== Reading ========================
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class VstepReadingStats {
        private int totalSectionAttempts;
        private Double averageScore;
        private Double bestScore;
        private List<ScoreHistoryPoint> scoreHistory;

        /** Score per part (Part 1, 2, 3, 4) — avgScore & bestScore from upa.score */
        private List<CategoryScoreStat> byPart;

        /** Score by reading topic */
        private List<CategoryScoreStat> byTopic;

        private List<WeakStrongAreaItem> weakAreas;
        private List<WeakStrongAreaItem> strongAreas;
    }

    // ======================== Writing ========================
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class VstepWritingStats {
        private int totalSectionAttempts;
        private Double averageScore;
        private Double bestScore;
        private List<ScoreHistoryPoint> scoreHistory;

        /** Score breakdown per AI criteria (Task Achievement, Coherence, Lexical, Grammar) */
        private Map<String, CriteriaStat> criteriaBreakdown;

        /** Score by writing topic */
        private List<CategoryScoreStat> byTopic;

        /** Most common strengths identified by AI */
        private List<FrequencyItem> commonStrengths;

        /** Most common areas for improvement identified by AI */
        private List<FrequencyItem> commonImprovements;
    }

    // ======================== Speaking ========================
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class VstepSpeakingStats {
        private int totalSectionAttempts;
        private Double averageScore;
        private Double bestScore;
        private List<ScoreHistoryPoint> scoreHistory;

        /** Score breakdown per AI criteria (Grammar & Vocabulary, Pronunciation, Fluency, etc.) */
        private Map<String, CriteriaStat> criteriaBreakdown;

        /** Score by speaking topic */
        private List<CategoryScoreStat> byTopic;

        /** Most common strengths */
        private List<FrequencyItem> commonStrengths;

        /** Most common errors by error category */
        private Map<String, List<FrequencyItem>> commonErrors;

        /** Most common improvements */
        private List<FrequencyItem> commonImprovements;
    }
}
