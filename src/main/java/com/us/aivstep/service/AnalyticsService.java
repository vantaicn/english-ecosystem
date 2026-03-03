package com.us.aivstep.service;

import com.us.aivstep.dto.analytics.GrammarExerciseStats;
import com.us.aivstep.dto.analytics.ListeningExerciseStats;
import com.us.aivstep.dto.analytics.OverallProfile;
import com.us.aivstep.dto.analytics.PronunciationExerciseStats;
import com.us.aivstep.dto.analytics.UserAnalyticsResponse;
import com.us.aivstep.dto.analytics.VstepOverallStats;
import com.us.aivstep.dto.analytics.FlyersOverallStats;
import java.time.LocalDateTime;

/**
 * Service for computing user analytics and learning statistics.
 */
public interface AnalyticsService {

    /**
     * Get full analytics for a user across all domains.
     * @param examType Can be "VSTEP" or "FLYER" or null for all.
     */
    UserAnalyticsResponse getFullAnalytics(Long userId, LocalDateTime from, LocalDateTime to, String examType);

    /**
     * Get grammar exercise statistics.
     */
    GrammarExerciseStats getGrammarStats(Long userId, LocalDateTime from, LocalDateTime to);

    /**
     * Get pronunciation exercise statistics.
     */
    PronunciationExerciseStats getPronunciationStats(Long userId, LocalDateTime from, LocalDateTime to);

    /**
     * Get listening exercise statistics.
     */
    ListeningExerciseStats getListeningExerciseStats(Long userId, LocalDateTime from, LocalDateTime to);

    /**
     * Get VSTEP overall statistics (all 4 skills).
     */
    VstepOverallStats getVstepStats(Long userId, LocalDateTime from, LocalDateTime to);

    /**
     * Get VSTEP statistics for a single skill.
     */
    Object getVstepSkillStats(Long userId, String skill, LocalDateTime from, LocalDateTime to);

    /**
     * Get Flyers overall statistics (all 3 skills).
     */
    FlyersOverallStats getFlyersStats(Long userId, LocalDateTime from, LocalDateTime to);

    /**
     * Get overall learning profile.
     */
    OverallProfile getOverallProfile(Long userId, LocalDateTime from, LocalDateTime to);
}
