package com.us.aivstep.service.impl;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.dto.analytics.FlyersOverallStats;
import com.us.aivstep.dto.analytics.GrammarExerciseStats;
import com.us.aivstep.dto.analytics.ListeningExerciseStats;
import com.us.aivstep.dto.analytics.OverallProfile;
import com.us.aivstep.dto.analytics.PronunciationExerciseStats;
import com.us.aivstep.dto.analytics.UserAnalyticsResponse;
import com.us.aivstep.dto.analytics.VstepOverallStats;
import com.us.aivstep.dto.analytics.common.CategoryScoreStat;
import com.us.aivstep.dto.analytics.common.CategoryStat;
import com.us.aivstep.dto.analytics.common.CriteriaStat;
import com.us.aivstep.dto.analytics.common.FrequencyItem;
import com.us.aivstep.dto.analytics.common.ScoreHistoryPoint;
import com.us.aivstep.dto.analytics.common.TimeSeriesPoint;
import com.us.aivstep.dto.analytics.common.TimeSeriesScorePoint;
import com.us.aivstep.dto.analytics.common.WeakStrongAreaItem;
import com.us.aivstep.entity.User;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.AnalyticsService;
import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of AnalyticsService.
 * Computes user learning statistics by aggregating data from exercise/test history tables.
 */
@Service
@Slf4j
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class AnalyticsServiceImpl implements AnalyticsService {

    private final EntityManager entityManager;
    private final UserRepository userRepository;
    private final ObjectMapper objectMapper;

    private static final double WEAK_THRESHOLD = 50.0;
    private static final double STRONG_THRESHOLD = 80.0;

    // ============================================================================================
    // PUBLIC API METHODS
    // ============================================================================================

    @Override
    public UserAnalyticsResponse getFullAnalytics(Long userId, LocalDateTime from, LocalDateTime to, String examType) {
        log.info("Computing full analytics for user {}, from={}, to={}, examType={}", userId, from, to, examType);
        
        UserAnalyticsResponse.UserAnalyticsResponseBuilder builder = UserAnalyticsResponse.builder()
            .overallProfile(getOverallProfile(userId, from, to))
            .grammarStats(getGrammarStats(userId, from, to))
            .pronunciationStats(getPronunciationStats(userId, from, to))
            .listeningExerciseStats(getListeningExerciseStats(userId, from, to));
            
        if ("VSTEP".equalsIgnoreCase(examType)) {
            builder.vstepStats(getVstepStats(userId, from, to));
        } else if ("FLYER".equalsIgnoreCase(examType)) {
            builder.flyersStats(getFlyersStats(userId, from, to));
        } else {
            builder.vstepStats(getVstepStats(userId, from, to))
                   .flyersStats(getFlyersStats(userId, from, to));
        }
        
        return builder.build();
    }

    @Override
    public OverallProfile getOverallProfile(Long userId, LocalDateTime from, LocalDateTime to) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        int grammarCount = countNative(
            "SELECT COUNT(*) FROM grammar_exercise_histories WHERE learner_id = :uid"
            + timeFilter("learned_at", from, to), userId, from, to);
        int pronCount = countNative(
            "SELECT COUNT(*) FROM pronunciation_exercise_histories WHERE learner_id = :uid"
            + timeFilter("learned_at", from, to), userId, from, to);
        int listenCount = countNative(
            "SELECT COUNT(*) FROM listening_exercise_histories WHERE learner_id = :uid"
            + timeFilter("learned_at", from, to), userId, from, to);

        int vstepTests = countNative(
            "SELECT COUNT(*) FROM full_vstep_test_histories WHERE user_id = :uid AND status = 'COMPLETED'"
            + timeFilter("start_time", from, to), userId, from, to);

        Double avgVstep = doubleNative(
            "SELECT AVG(score) FROM full_vstep_test_histories WHERE user_id = :uid AND status = 'COMPLETED'"
            + timeFilter("start_time", from, to), userId, from, to);

        // Skill radar chart
        Map<String, Double> radar = new LinkedHashMap<>();
        radar.put("Listening", avgSkillScore(userId, "L", from, to));
        radar.put("Reading", avgSkillScore(userId, "R", from, to));
        radar.put("Writing", avgSkillScore(userId, "W", from, to));
        radar.put("Speaking", avgSkillScore(userId, "S", from, to));

        // Learning activity heatmap
        Map<LocalDate, Integer> heatmap = buildActivityHeatmap(userId, from, to);

        return OverallProfile.builder()
            .totalExercisesDone(grammarCount + pronCount + listenCount)
            .totalVstepTestsTaken(vstepTests)
            .averageVstepScore(avgVstep)
            .currentStreak(user.getStreak() != null ? user.getStreak() : 0)
            .longestStreak(0) // longest_streak exists in DB but not mapped in User entity
            .totalLearningDays(heatmap.size())
            .learningActivityByDate(heatmap)
            .skillRadarChart(radar)
            .build();
    }

    @Override
    public GrammarExerciseStats getGrammarStats(Long userId, LocalDateTime from, LocalDateTime to) {
        log.info("Computing grammar stats for user {}", userId);

        String baseJoin = "FROM grammar_exercise_histories h "
            + "JOIN grammar_exercises e ON h.grammar_exercise_id = e.id "
            + "LEFT JOIN topics t ON e.topic_id = t.id "
            + "LEFT JOIN grammars g ON e.grammar_id = g.id "
            + "WHERE h.learner_id = :uid" 
            + timeFilter("h.learned_at", from, to);

        int totalAttempts = countNative("SELECT COUNT(*) " + baseJoin, userId, from, to);
        int correctCount = countNative(
            "SELECT COUNT(*) " + baseJoin + " AND LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer))",
            userId, from, to);

        List<CategoryStat> byLevel = categoryStatsNative(
            "SELECT CAST(e.level AS TEXT) as cat, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY e.level ORDER BY e.level",
            userId, from, to);

        List<CategoryStat> byQuestionType = categoryStatsNative(
            "SELECT CAST(e.question_type AS TEXT) as cat, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY e.question_type ORDER BY e.question_type",
            userId, from, to);

        List<CategoryStat> byTopic = categoryStatsNative(
            "SELECT COALESCE(t.name, 'Unknown') as cat, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY t.name ORDER BY total DESC",
            userId, from, to);

        List<CategoryStat> byGrammar = categoryStatsNative(
            "SELECT COALESCE(g.name, 'Unknown') as cat, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY g.name ORDER BY total DESC",
            userId, from, to);

        List<TimeSeriesPoint> progress = timeSeriesAccuracyNative(
            "SELECT DATE_TRUNC('week', h.learned_at)::date as week_start, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY week_start ORDER BY week_start",
            userId, from, to);

        // Identify weak/strong areas
        List<WeakStrongAreaItem> weakAreas = new ArrayList<>();
        List<WeakStrongAreaItem> strongAreas = new ArrayList<>();
        classifyAreas(byLevel, "level", weakAreas, strongAreas);
        classifyAreas(byQuestionType, "questionType", weakAreas, strongAreas);
        classifyAreas(byTopic, "topic", weakAreas, strongAreas);
        classifyAreas(byGrammar, "grammar", weakAreas, strongAreas);

        return GrammarExerciseStats.builder()
            .totalAttempts(totalAttempts)
            .correctCount(correctCount)
            .incorrectCount(totalAttempts - correctCount)
            .accuracyRate(round2(totalAttempts > 0 ? (double) correctCount / totalAttempts * 100 : 0))
            .byLevel(byLevel)
            .byQuestionType(byQuestionType)
            .byTopic(byTopic)
            .byGrammar(byGrammar)
            .weakAreas(weakAreas)
            .strongAreas(strongAreas)
            .progressOverTime(progress)
            .build();
    }

    @Override
    public PronunciationExerciseStats getPronunciationStats(Long userId, LocalDateTime from, LocalDateTime to) {
        log.info("Computing pronunciation stats for user {}", userId);

        String baseJoin = "FROM pronunciation_exercise_histories h "
            + "JOIN pronunciation_exercises e ON h.pronunciation_exercise_id = e.id "
            + "LEFT JOIN topics t ON e.topic_id = t.id "
            + "WHERE h.learner_id = :uid AND h.score IS NOT NULL" 
            + timeFilter("h.learned_at", from, to);

        int totalAttempts = countNative("SELECT COUNT(*) " + baseJoin, userId, from, to);
        Double avgScore = doubleNative("SELECT AVG(h.score) " + baseJoin, userId, from, to);

        List<CategoryScoreStat> byLevel = categoryScoreStatsNative(
            "SELECT CAST(e.level AS TEXT) as cat, COUNT(*) as total, "
            + "AVG(h.score) as avg_score, MAX(h.score) as best_score "
            + baseJoin + " GROUP BY e.level ORDER BY e.level",
            userId, from, to);

        List<CategoryScoreStat> byType = categoryScoreStatsNative(
            "SELECT CAST(e.type AS TEXT) as cat, COUNT(*) as total, "
            + "AVG(h.score) as avg_score, MAX(h.score) as best_score "
            + baseJoin + " GROUP BY e.type ORDER BY e.type",
            userId, from, to);

        List<CategoryScoreStat> byTopic = categoryScoreStatsNative(
            "SELECT COALESCE(t.name, 'Unknown') as cat, COUNT(*) as total, "
            + "AVG(h.score) as avg_score, MAX(h.score) as best_score "
            + baseJoin + " GROUP BY t.name ORDER BY total DESC",
            userId, from, to);

        List<TimeSeriesScorePoint> progress = timeSeriesScoreNative(
            "SELECT DATE_TRUNC('week', h.learned_at)::date as week_start, "
            + "AVG(h.score) as avg_score, COUNT(*) as total "
            + baseJoin + " GROUP BY week_start ORDER BY week_start",
            userId, from, to);

        // Weak/strong areas for score-based
        List<WeakStrongAreaItem> weakAreas = new ArrayList<>();
        List<WeakStrongAreaItem> strongAreas = new ArrayList<>();
        classifyScoreAreas(byLevel, "level", weakAreas, strongAreas);
        classifyScoreAreas(byType, "type", weakAreas, strongAreas);
        classifyScoreAreas(byTopic, "topic", weakAreas, strongAreas);

        return PronunciationExerciseStats.builder()
            .totalAttempts(totalAttempts)
            .averageScore(round2(avgScore != null ? avgScore : 0))
            .byLevel(byLevel)
            .byType(byType)
            .byTopic(byTopic)
            .weakAreas(weakAreas)
            .strongAreas(strongAreas)
            .progressOverTime(progress)
            .build();
    }

    @Override
    public ListeningExerciseStats getListeningExerciseStats(Long userId, LocalDateTime from, LocalDateTime to) {
        log.info("Computing listening exercise stats for user {}", userId);

        String baseJoin = "FROM listening_exercise_histories h "
            + "JOIN listening_exercises e ON h.listening_exercise_id = e.id "
            + "LEFT JOIN topics t ON e.topic_id = t.id "
            + "WHERE h.learner_id = :uid" + timeFilter("h.learned_at", from, to);

        int totalAttempts = countNative("SELECT COUNT(*) " + baseJoin, userId, from, to);
        int correctCount = countNative(
            "SELECT COUNT(*) " + baseJoin + " AND LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer))",
            userId, from, to);

        List<CategoryStat> byLevel = categoryStatsNative(
            "SELECT CAST(e.level AS TEXT) as cat, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY e.level ORDER BY e.level",
            userId, from, to);

        List<CategoryStat> byQuestionType = categoryStatsNative(
            "SELECT CAST(e.question_type AS TEXT) as cat, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY e.question_type ORDER BY e.question_type",
            userId, from, to);

        List<CategoryStat> byTopic = categoryStatsNative(
            "SELECT COALESCE(t.name, 'Unknown') as cat, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY t.name ORDER BY total DESC",
            userId, from, to);

        List<TimeSeriesPoint> progress = timeSeriesAccuracyNative(
            "SELECT DATE_TRUNC('week', h.learned_at)::date as week_start, COUNT(*) as total, "
            + "SUM(CASE WHEN LOWER(TRIM(h.user_answer)) = LOWER(TRIM(e.answer)) THEN 1 ELSE 0 END) as correct "
            + baseJoin + " GROUP BY week_start ORDER BY week_start",
            userId, from, to);

        List<WeakStrongAreaItem> weakAreas = new ArrayList<>();
        List<WeakStrongAreaItem> strongAreas = new ArrayList<>();
        classifyAreas(byLevel, "level", weakAreas, strongAreas);
        classifyAreas(byQuestionType, "questionType", weakAreas, strongAreas);
        classifyAreas(byTopic, "topic", weakAreas, strongAreas);

        return ListeningExerciseStats.builder()
            .totalAttempts(totalAttempts)
            .correctCount(correctCount)
            .incorrectCount(totalAttempts - correctCount)
            .accuracyRate(totalAttempts > 0 ? (double) correctCount / totalAttempts * 100 : 0)
            .byLevel(byLevel)
            .byQuestionType(byQuestionType)
            .byTopic(byTopic)
            .weakAreas(weakAreas)
            .strongAreas(strongAreas)
            .progressOverTime(progress)
            .build();
    }

    @Override
    public VstepOverallStats getVstepStats(Long userId, LocalDateTime from, LocalDateTime to) {
        log.info("Computing VSTEP stats for user {}", userId);

        int fullTests = countNative(
            "SELECT COUNT(*) FROM full_vstep_test_histories WHERE user_id = :uid AND status = 'COMPLETED'"
            + timeFilter("start_time", from, to), userId, from, to);
        Double avgFull = doubleNative(
            "SELECT AVG(score) FROM full_vstep_test_histories WHERE user_id = :uid AND status = 'COMPLETED'"
            + timeFilter("start_time", from, to), userId, from, to);
        Double bestFull = doubleNative(
            "SELECT MAX(score) FROM full_vstep_test_histories WHERE user_id = :uid AND status = 'COMPLETED'"
            + timeFilter("start_time", from, to), userId, from, to);

        return VstepOverallStats.builder()
            .totalFullTestsTaken(fullTests)
            .averageFullTestScore(avgFull)
            .bestFullTestScore(bestFull)
            .listening(buildVstepListeningStats(userId, from, to))
            .reading(buildVstepReadingStats(userId, from, to))
            .writing(buildVstepWritingStats(userId, from, to))
            .speaking(buildVstepSpeakingStats(userId, from, to))
            .build();
    }

    @Override
    public Object getVstepSkillStats(Long userId, String skill, LocalDateTime from, LocalDateTime to) {
        return switch (skill.toUpperCase()) {
            case "LISTENING", "L" -> buildVstepListeningStats(userId, from, to);
            case "READING", "R" -> buildVstepReadingStats(userId, from, to);
            case "WRITING", "W" -> buildVstepWritingStats(userId, from, to);
            case "SPEAKING", "S" -> buildVstepSpeakingStats(userId, from, to);
            default -> throw new IllegalArgumentException("Invalid skill: " + skill);
        };
    }

    // ============================================================================================
    // VSTEP SKILL BUILDERS
    // ============================================================================================

    private VstepOverallStats.VstepListeningStats buildVstepListeningStats(
            Long userId, LocalDateTime from, LocalDateTime to) {
        
        String sectionBase = "FROM vstep_section_histories vsh "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "WHERE vsh.user_id = :uid AND CAST(vs.skill AS TEXT) = 'L' AND vsh.status = 'COMPLETED'"
            + timeFilter("vsh.start_time", from, to);

        int attempts = countNative("SELECT COUNT(*) " + sectionBase, userId, from, to);
        Double avgScore = round2Nullable(doubleNative("SELECT AVG(vsh.score) " + sectionBase, userId, from, to));
        Double bestScore = round2Nullable(doubleNative("SELECT MAX(vsh.score) " + sectionBase, userId, from, to));

        List<ScoreHistoryPoint> scoreHistory = scoreHistoryNative(
            "SELECT vsh.end_time, vsh.score, vs.name " + sectionBase + " ORDER BY vsh.end_time",
            userId, from, to);

        // Score by part from upa.score
        List<CategoryScoreStat> byPart = mcqScoreByPart(userId, "L", from, to);

        // Weak/strong areas based on score
        List<WeakStrongAreaItem> weakAreas = new ArrayList<>();
        List<WeakStrongAreaItem> strongAreas = new ArrayList<>();
        classifyScoreAreas(byPart, "part", weakAreas, strongAreas);

        return VstepOverallStats.VstepListeningStats.builder()
            .totalSectionAttempts(attempts)
            .averageScore(avgScore)
            .bestScore(bestScore)
            .scoreHistory(scoreHistory)
            .byPart(byPart)
            .byTopic(Collections.emptyList()) // Topics from transcript
            .weakAreas(weakAreas)
            .strongAreas(strongAreas)
            .build();
    }

    private VstepOverallStats.VstepReadingStats buildVstepReadingStats(
            Long userId, LocalDateTime from, LocalDateTime to) {
        
        String sectionBase = "FROM vstep_section_histories vsh "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "WHERE vsh.user_id = :uid AND CAST(vs.skill AS TEXT) = 'R' AND vsh.status = 'COMPLETED'"
            + timeFilter("vsh.start_time", from, to);

        int attempts = countNative("SELECT COUNT(*) " + sectionBase, userId, from, to);
        Double avgScore = round2Nullable(doubleNative("SELECT AVG(vsh.score) " + sectionBase, userId, from, to));
        Double bestScore = round2Nullable(doubleNative("SELECT MAX(vsh.score) " + sectionBase, userId, from, to));

        List<ScoreHistoryPoint> scoreHistory = scoreHistoryNative(
            "SELECT vsh.end_time, vsh.score, vs.name " + sectionBase + " ORDER BY vsh.end_time",
            userId, from, to);

        // Score by part from upa.score
        List<CategoryScoreStat> byPart = mcqScoreByPart(userId, "R", from, to);

        // Reading topic from vstep_reading_parts.topic — use upa.score per part
        List<CategoryScoreStat> byTopic = categoryScoreStatsNative(
            "SELECT COALESCE(vrp.topic, 'Unknown') as cat, COUNT(*) as total, "
            + "AVG(upa.score) as avg_score, MAX(upa.score) as best_score "
            + "FROM user_vstep_part_answers upa "
            + "JOIN vstep_section_histories vsh ON upa.section_history_id = vsh.id "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "JOIN vstep_reading_parts vrp ON upa.part_id = vrp.id "
            + "WHERE vsh.user_id = :uid AND CAST(upa.type AS TEXT) = 'R' AND vsh.status = 'COMPLETED'"
            + timeFilter("vsh.start_time", from, to)
            + " GROUP BY vrp.topic ORDER BY total DESC",
            userId, from, to);

        // Weak/strong areas based on score
        List<WeakStrongAreaItem> weakAreas = new ArrayList<>();
        List<WeakStrongAreaItem> strongAreas = new ArrayList<>();
        classifyScoreAreas(byPart, "part", weakAreas, strongAreas);
        classifyScoreAreas(byTopic, "topic", weakAreas, strongAreas);

        return VstepOverallStats.VstepReadingStats.builder()
            .totalSectionAttempts(attempts)
            .averageScore(avgScore)
            .bestScore(bestScore)
            .scoreHistory(scoreHistory)
            .byPart(byPart)
            .byTopic(byTopic)
            .weakAreas(weakAreas)
            .strongAreas(strongAreas)
            .build();
    }

    private VstepOverallStats.VstepWritingStats buildVstepWritingStats(
            Long userId, LocalDateTime from, LocalDateTime to) {
        
        String sectionBase = "FROM vstep_section_histories vsh "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "WHERE vsh.user_id = :uid AND CAST(vs.skill AS TEXT) = 'W' AND vsh.status = 'COMPLETED'"
            + timeFilter("vsh.start_time", from, to);

        int attempts = countNative("SELECT COUNT(*) " + sectionBase, userId, from, to);
        Double avgScore = doubleNative("SELECT AVG(vsh.score) " + sectionBase, userId, from, to);
        Double bestScore = doubleNative("SELECT MAX(vsh.score) " + sectionBase, userId, from, to);

        List<ScoreHistoryPoint> scoreHistory = scoreHistoryNative(
            "SELECT vsh.end_time, vsh.score, vs.name " + sectionBase + " ORDER BY vsh.end_time",
            userId, from, to);

        // Parse AI review JSON from user_vstep_part_answers for criteria breakdown
        List<Object[]> reviewRows = nativeQuery(
            "SELECT upa.review, vsh.end_time FROM user_vstep_part_answers upa "
            + "JOIN vstep_section_histories vsh ON upa.section_history_id = vsh.id "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "WHERE vsh.user_id = :uid AND CAST(upa.type AS TEXT) = 'W' "
            + "AND upa.review IS NOT NULL AND upa.review NOT LIKE 'Error%' "
            + "AND vsh.status = 'COMPLETED'" + timeFilter("vsh.start_time", from, to),
            userId, from, to);

        Map<String, CriteriaStat> criteria = parseWritingCriteria(reviewRows);
        List<FrequencyItem> commonStrengths = parseFrequencyFromReviews(reviewRows, "strengths");
        List<FrequencyItem> commonImprovements = parseFrequencyFromReviews(reviewRows, "improvements");

        // Topic from writing parts
        List<CategoryScoreStat> byTopic = categoryScoreStatsNative(
            "SELECT COALESCE(t.name, 'Unknown') as cat, COUNT(*) as total, "
            + "AVG(upa.score) as avg_score, MAX(upa.score) as best_score "
            + "FROM user_vstep_part_answers upa "
            + "JOIN vstep_section_histories vsh ON upa.section_history_id = vsh.id "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "JOIN vstep_writing_parts vwp ON upa.part_id = vwp.id "
            + "JOIN topics t ON vwp.topic_id = t.id "
            + "WHERE vsh.user_id = :uid AND CAST(upa.type AS TEXT) = 'W' "
            + "AND vsh.status = 'COMPLETED' AND upa.score IS NOT NULL"
            + timeFilter("vsh.start_time", from, to)
            + " GROUP BY t.name ORDER BY total DESC",
            userId, from, to);

        return VstepOverallStats.VstepWritingStats.builder()
            .totalSectionAttempts(attempts)
            .averageScore(avgScore)
            .bestScore(bestScore)
            .scoreHistory(scoreHistory)
            .criteriaBreakdown(criteria)
            .byTopic(byTopic)
            .commonStrengths(commonStrengths)
            .commonImprovements(commonImprovements)
            .build();
    }

    private VstepOverallStats.VstepSpeakingStats buildVstepSpeakingStats(
            Long userId, LocalDateTime from, LocalDateTime to) {
        
        String sectionBase = "FROM vstep_section_histories vsh "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "WHERE vsh.user_id = :uid AND CAST(vs.skill AS TEXT) = 'S' AND vsh.status = 'COMPLETED'"
            + timeFilter("vsh.start_time", from, to);

        int attempts = countNative("SELECT COUNT(*) " + sectionBase, userId, from, to);
        Double avgScore = doubleNative("SELECT AVG(vsh.score) " + sectionBase, userId, from, to);
        Double bestScore = doubleNative("SELECT MAX(vsh.score) " + sectionBase, userId, from, to);

        List<ScoreHistoryPoint> scoreHistory = scoreHistoryNative(
            "SELECT vsh.end_time, vsh.score, vs.name " + sectionBase + " ORDER BY vsh.end_time",
            userId, from, to);

        // Parse AI review JSON for speaking criteria
        List<Object[]> reviewRows = nativeQuery(
            "SELECT upa.review, vsh.end_time FROM user_vstep_part_answers upa "
            + "JOIN vstep_section_histories vsh ON upa.section_history_id = vsh.id "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "WHERE vsh.user_id = :uid AND CAST(upa.type AS TEXT) = 'S' "
            + "AND upa.review IS NOT NULL AND upa.review NOT LIKE 'Error%' "
            + "AND vsh.status = 'COMPLETED'" + timeFilter("vsh.start_time", from, to),
            userId, from, to);

        Map<String, CriteriaStat> criteria = parseSpeakingCriteria(reviewRows);
        List<FrequencyItem> commonStrengths = parseFrequencyFromReviews(reviewRows, "strengths");
        List<FrequencyItem> commonImprovements = parseFrequencyFromReviews(reviewRows, "improvements");
        Map<String, List<FrequencyItem>> commonErrors = parseSpeakingErrors(reviewRows);

        // Topic from speaking parts
        List<CategoryScoreStat> byTopic = categoryScoreStatsNative(
            "SELECT COALESCE(t.name, 'Unknown') as cat, COUNT(*) as total, "
            + "AVG(upa.score) as avg_score, MAX(upa.score) as best_score "
            + "FROM user_vstep_part_answers upa "
            + "JOIN vstep_section_histories vsh ON upa.section_history_id = vsh.id "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "JOIN vstep_speaking_parts vsp ON upa.part_id = vsp.id "
            + "JOIN topics t ON vsp.topic_id = t.id "
            + "WHERE vsh.user_id = :uid AND CAST(upa.type AS TEXT) = 'S' "
            + "AND vsh.status = 'COMPLETED' AND upa.score IS NOT NULL"
            + timeFilter("vsh.start_time", from, to)
            + " GROUP BY t.name ORDER BY total DESC",
            userId, from, to);

        return VstepOverallStats.VstepSpeakingStats.builder()
            .totalSectionAttempts(attempts)
            .averageScore(avgScore)
            .bestScore(bestScore)
            .scoreHistory(scoreHistory)
            .criteriaBreakdown(criteria)
            .byTopic(byTopic)
            .commonStrengths(commonStrengths)
            .commonErrors(commonErrors)
            .commonImprovements(commonImprovements)
            .build();
    }

    // ============================================================================================
    // FLYERS OVERALL & SKILL STATS
    // ============================================================================================

    @Override
    public FlyersOverallStats getFlyersStats(Long userId, LocalDateTime from, LocalDateTime to) {
        log.info("Computing Flyers overall stats for user {}", userId);

        String baseCondition = "WHERE user_id = :uid AND status = 'COMPLETED'" + timeFilter("start_time", from, to);
        int totalTests = countNative("SELECT COUNT(*) FROM full_flyer_test_histories " + baseCondition, userId, from, to);
        Double avgTotalScore = doubleNative("SELECT AVG(score) FROM full_flyer_test_histories " + baseCondition, userId, from, to);
        Double bestTotalScore = doubleNative("SELECT MAX(score) FROM full_flyer_test_histories " + baseCondition, userId, from, to);

        return FlyersOverallStats.builder()
            .totalFullTestsTaken(totalTests)
            .averageTotalShields(round2Nullable(avgTotalScore))
            .bestTotalShields(round2Nullable(bestTotalScore))
            .listening(buildFlyersListeningStats(userId, from, to))
            .readingWriting(buildFlyersReadingWritingStats(userId, from, to))
            .speaking(buildFlyersSpeakingStats(userId, from, to))
            .build();
    }

    private FlyersOverallStats.FlyersListeningStats buildFlyersListeningStats(Long userId, LocalDateTime from, LocalDateTime to) {
        String sectionBase = "FROM flyer_section_histories fsh "
            + "JOIN flyer_sections fs ON fsh.section_id = fs.id "
            + "WHERE fsh.user_id = :uid AND CAST(fs.skill AS TEXT) = 'L' AND fsh.status = 'COMPLETED'"
            + timeFilter("fsh.start_time", from, to);

        int attempts = countNative("SELECT COUNT(*) " + sectionBase, userId, from, to);
        Double avgScore = round2Nullable(doubleNative("SELECT AVG(fsh.score) " + sectionBase, userId, from, to));
        Double bestScore = round2Nullable(doubleNative("SELECT MAX(fsh.score) " + sectionBase, userId, from, to));

        List<ScoreHistoryPoint> scoreHistory = scoreHistoryNative(
            "SELECT fsh.end_time, fsh.score, fs.name " + sectionBase + " ORDER BY fsh.end_time",
            userId, from, to);

        List<CategoryScoreStat> byPart = flyerScoreByPartNative(userId, "L", from, to);

        List<WeakStrongAreaItem> weakAreas = new ArrayList<>();
        List<WeakStrongAreaItem> strongAreas = new ArrayList<>();
        classifyScoreAreas(byPart, "part", weakAreas, strongAreas);

        return FlyersOverallStats.FlyersListeningStats.builder()
            .totalSectionAttempts(attempts)
            .averageShields(avgScore)
            .bestShields(bestScore)
            .scoreHistory(scoreHistory)
            .byPart(byPart)
            .weakAreas(weakAreas)
            .strongAreas(strongAreas)
            .build();
    }

    private FlyersOverallStats.FlyersReadingWritingStats buildFlyersReadingWritingStats(Long userId, LocalDateTime from, LocalDateTime to) {
        String sectionBase = "FROM flyer_section_histories fsh "
            + "JOIN flyer_sections fs ON fsh.section_id = fs.id "
            + "WHERE fsh.user_id = :uid AND CAST(fs.skill AS TEXT) = 'RW' AND fsh.status = 'COMPLETED'"
            + timeFilter("fsh.start_time", from, to);

        int attempts = countNative("SELECT COUNT(*) " + sectionBase, userId, from, to);
        Double avgScore = round2Nullable(doubleNative("SELECT AVG(fsh.score) " + sectionBase, userId, from, to));
        Double bestScore = round2Nullable(doubleNative("SELECT MAX(fsh.score) " + sectionBase, userId, from, to));

        List<ScoreHistoryPoint> scoreHistory = scoreHistoryNative(
            "SELECT fsh.end_time, fsh.score, fs.name " + sectionBase + " ORDER BY fsh.end_time",
            userId, from, to);

        List<CategoryScoreStat> byPart = flyerScoreByPartNative(userId, "RW", from, to);

        List<WeakStrongAreaItem> weakAreas = new ArrayList<>();
        List<WeakStrongAreaItem> strongAreas = new ArrayList<>();
        classifyScoreAreas(byPart, "part", weakAreas, strongAreas);

        return FlyersOverallStats.FlyersReadingWritingStats.builder()
            .totalSectionAttempts(attempts)
            .averageShields(avgScore)
            .bestShields(bestScore)
            .scoreHistory(scoreHistory)
            .byPart(byPart)
            .weakAreas(weakAreas)
            .strongAreas(strongAreas)
            .build();
    }

    private FlyersOverallStats.FlyersSpeakingStats buildFlyersSpeakingStats(Long userId, LocalDateTime from, LocalDateTime to) {
        String sectionBase = "FROM flyer_section_histories fsh "
            + "JOIN flyer_sections fs ON fsh.section_id = fs.id "
            + "WHERE fsh.user_id = :uid AND CAST(fs.skill AS TEXT) = 'S' AND fsh.status = 'COMPLETED'"
            + timeFilter("fsh.start_time", from, to);

        int attempts = countNative("SELECT COUNT(*) " + sectionBase, userId, from, to);
        Double avgScore = round2Nullable(doubleNative("SELECT AVG(fsh.score) " + sectionBase, userId, from, to));
        Double bestScore = round2Nullable(doubleNative("SELECT MAX(fsh.score) " + sectionBase, userId, from, to));

        List<ScoreHistoryPoint> scoreHistory = scoreHistoryNative(
            "SELECT fsh.end_time, fsh.score, fs.name " + sectionBase + " ORDER BY fsh.end_time",
            userId, from, to);

        List<CategoryScoreStat> byPart = flyerScoreByPartNative(userId, "S", from, to);

        // Fetch AI reviews
        List<Object[]> reviewRows = nativeQuery(
            "SELECT fsh.review " + sectionBase + " AND fsh.review IS NOT NULL",
            userId, from, to);

        List<FrequencyItem> commonStrengths = parseFrequencyFromReviews(reviewRows, "strengths");
        List<FrequencyItem> commonImprovements = parseFrequencyFromReviews(reviewRows, "improvements");

        return FlyersOverallStats.FlyersSpeakingStats.builder()
            .totalSectionAttempts(attempts)
            .averageShields(avgScore)
            .bestShields(bestScore)
            .scoreHistory(scoreHistory)
            .byPart(byPart)
            .commonStrengths(commonStrengths)
            .commonImprovements(commonImprovements)
            .build();
    }

    private List<CategoryScoreStat> flyerScoreByPartNative(Long userId, String type, LocalDateTime from, LocalDateTime to) {
        String sql = "SELECT p.part_number as cat, COUNT(*) as total, AVG(upa.score) as avg_score, MAX(upa.score) as best_score "
            + "FROM user_flyer_part_answers upa "
            + "JOIN flyer_section_histories fsh ON upa.section_history_id = fsh.id "
            + "JOIN flyer_sections fs ON fsh.section_id = fs.id ";
            
        if ("L".equals(type)) {
            sql += "JOIN flyer_listening_parts p ON upa.part_id = p.id ";
        } else if ("RW".equals(type)) {
            sql += "JOIN flyer_reading_writing_parts p ON upa.part_id = p.id ";
        } else if ("S".equals(type)) {
            sql += "JOIN flyer_speaking_parts p ON upa.part_id = p.id ";
        }

        sql += "WHERE fsh.user_id = :uid AND CAST(upa.type AS TEXT) = :type AND fsh.status = 'COMPLETED'"
            + timeFilter("fsh.start_time", from, to)
            + " GROUP BY p.id, p.part_number ORDER BY p.id, p.part_number";

        Query q = entityManager.createNativeQuery(sql);
        q.setParameter("uid", userId);
        q.setParameter("type", type);
        if (from != null) q.setParameter("from", from);
        if (to != null) q.setParameter("to", to);

        List<Object[]> rows = q.getResultList();
        List<CategoryScoreStat> res = new ArrayList<>();
        for (Object[] row : rows) {
            String cat = row[0] != null ? "Part " + row[0].toString() : "Unknown";
            Number avg = (Number) row[2];
            Number max = (Number) row[3];
            double avgScore = avg != null ? avg.doubleValue() : 0.0;
            double maxScore = max != null ? max.doubleValue() : 0.0;
            res.add(new CategoryScoreStat(cat, 0, round2Nullable(avgScore), round2Nullable(maxScore)));
        }
        return res;
    }

    // ============================================================================================
    // MCQ ACCURACY BY PART (for Listening and Reading)
    // ============================================================================================

    /**
     * Calculate per-part accuracy for VSTEP Listening/Reading.
     * Uses upa.score (per-part score stored in user_vstep_part_answers)
     * which gives actual per-part performance rather than section-level score.
     */
    private List<CategoryScoreStat> mcqScoreByPart(Long userId, String mcqType, 
            LocalDateTime from, LocalDateTime to) {
        
        String sql = "SELECT vlp.part_number, COUNT(*), AVG(upa.score), MAX(upa.score) "
            + "FROM user_vstep_part_answers upa "
            + "JOIN vstep_section_histories vsh ON upa.section_history_id = vsh.id ";
        
        if ("L".equals(mcqType)) {
            sql += "JOIN vstep_listening_parts vlp ON upa.part_id = vlp.id ";
        } else {
            sql += "JOIN vstep_reading_parts vlp ON upa.part_id = vlp.id ";
        }
        
        sql += "WHERE vsh.user_id = :uid AND CAST(upa.type AS TEXT) = '" + mcqType + "' "
            + "AND vsh.status = 'COMPLETED'" + timeFilter("vsh.start_time", from, to)
            + " GROUP BY vlp.part_number ORDER BY vlp.part_number";

        List<Object[]> rows = nativeQuery(sql, userId, from, to);
        List<CategoryScoreStat> results = new ArrayList<>();
        for (Object[] row : rows) {
            String partNumber = row[0] != null ? row[0].toString() : "Unknown";
            int count = toInt(row[1]);
            double avgScore = round2(toDouble(row[2]));
            double bestScore = round2(toDouble(row[3]));
            results.add(CategoryScoreStat.builder()
                .name("Part " + partNumber)
                .totalAttempts(count)
                .averageScore(avgScore)
                .bestScore(bestScore)
                .build());
        }
        return results;
    }

    // ============================================================================================
    // AI REVIEW JSON PARSING
    // ============================================================================================

    /**
     * Parse Writing review JSON for criteria breakdown.
     * Review format: {"scores": {"Task Achievement": {"score":7, "comment":"..."}, ...}, "final_score":6.5, ...}
     */
    private Map<String, CriteriaStat> parseWritingCriteria(List<Object[]> reviewRows) {
        Map<String, List<Double>> scoresByKey = new HashMap<>();
        Map<String, Double> latestByKey = new HashMap<>();
        Map<String, List<TimeSeriesScorePoint>> trendByKey = new HashMap<>();

        for (Object[] row : reviewRows) {
            String reviewJson = row[0] != null ? row[0].toString() : null;
            LocalDateTime date = toLocalDateTime(row[1]);
            if (reviewJson == null || date == null) continue;

            try {
                JsonNode root = objectMapper.readTree(reviewJson);
                JsonNode scores = root.get("scores");
                if (scores == null || !scores.isObject()) continue;

                scores.fields().forEachRemaining(entry -> {
                    String key = entry.getKey();
                    JsonNode detail = entry.getValue();
                    if (detail != null && detail.has("score")) {
                        double score = detail.get("score").asDouble();
                        scoresByKey.computeIfAbsent(key, k -> new ArrayList<>()).add(score);
                        latestByKey.put(key, score);
                        trendByKey.computeIfAbsent(key, k -> new ArrayList<>())
                            .add(TimeSeriesScorePoint.builder()
                                .date(date.toLocalDate())
                                .averageScore(score)
                                .totalAttempts(1)
                                .build());
                    }
                });
            } catch (Exception e) {
                log.warn("Failed to parse writing review JSON", e);
            }
        }

        Map<String, CriteriaStat> result = new LinkedHashMap<>();
        scoresByKey.forEach((key, scores) -> {
            double avg = scores.stream().mapToDouble(d -> d).average().orElse(0);
            double best = scores.stream().mapToDouble(d -> d).max().orElse(0);
            result.put(key, CriteriaStat.builder()
                .criteriaName(key)
                .averageScore(Math.round(avg * 100.0) / 100.0)
                .bestScore(best)
                .latestScore(latestByKey.getOrDefault(key, 0.0))
                .trend(trendByKey.getOrDefault(key, Collections.emptyList()))
                .build());
        });
        return result;
    }

    /**
     * Parse Speaking review JSON for criteria breakdown.
     * Review format: {"overall_scores": {"Grammar & Vocabulary": {"score":6, "comment":"..."}, ...}, ...}
     */
    private Map<String, CriteriaStat> parseSpeakingCriteria(List<Object[]> reviewRows) {
        Map<String, List<Double>> scoresByKey = new HashMap<>();
        Map<String, Double> latestByKey = new HashMap<>();
        Map<String, List<TimeSeriesScorePoint>> trendByKey = new HashMap<>();

        for (Object[] row : reviewRows) {
            String reviewJson = row[0] != null ? row[0].toString() : null;
            LocalDateTime date = toLocalDateTime(row[1]);
            if (reviewJson == null || date == null) continue;

            try {
                JsonNode root = objectMapper.readTree(reviewJson);
                JsonNode overallScores = root.get("overall_scores");
                if (overallScores == null || !overallScores.isObject()) continue;

                overallScores.fields().forEachRemaining(entry -> {
                    String key = entry.getKey();
                    JsonNode detail = entry.getValue();
                    if (detail != null && detail.has("score")) {
                        double score = detail.get("score").asDouble();
                        scoresByKey.computeIfAbsent(key, k -> new ArrayList<>()).add(score);
                        latestByKey.put(key, score);
                        trendByKey.computeIfAbsent(key, k -> new ArrayList<>())
                            .add(TimeSeriesScorePoint.builder()
                                .date(date.toLocalDate())
                                .averageScore(score)
                                .totalAttempts(1)
                                .build());
                    }
                });
            } catch (Exception e) {
                log.warn("Failed to parse speaking review JSON", e);
            }
        }

        Map<String, CriteriaStat> result = new LinkedHashMap<>();
        scoresByKey.forEach((key, scores) -> {
            double avg = scores.stream().mapToDouble(d -> d).average().orElse(0);
            double best = scores.stream().mapToDouble(d -> d).max().orElse(0);
            result.put(key, CriteriaStat.builder()
                .criteriaName(key)
                .averageScore(Math.round(avg * 100.0) / 100.0)
                .bestScore(best)
                .latestScore(latestByKey.getOrDefault(key, 0.0))
                .trend(trendByKey.getOrDefault(key, Collections.emptyList()))
                .build());
        });
        return result;
    }

    /**
     * Parse frequency of strengths/improvements from review JSON arrays.
     */
    private List<FrequencyItem> parseFrequencyFromReviews(List<Object[]> reviewRows, String fieldName) {
        Map<String, Integer> freqMap = new HashMap<>();

        for (Object[] row : reviewRows) {
            String reviewJson = row[0] != null ? row[0].toString() : null;
            if (reviewJson == null) continue;

            try {
                JsonNode root = objectMapper.readTree(reviewJson);
                JsonNode arrayNode = root.get(fieldName);
                if (arrayNode != null && arrayNode.isArray()) {
                    for (JsonNode item : arrayNode) {
                        String text = item.asText().trim();
                        if (!text.isEmpty()) {
                            freqMap.merge(text, 1, Integer::sum);
                        }
                    }
                }
            } catch (Exception e) {
                log.warn("Failed to parse {} from review JSON", fieldName, e);
            }
        }

        return freqMap.entrySet().stream()
            .sorted(Map.Entry.<String, Integer>comparingByValue().reversed())
            .limit(10)
            .map(e -> FrequencyItem.builder().content(e.getKey()).count(e.getValue()).build())
            .collect(Collectors.toList());
    }

    /**
     * Parse speaking errors from review JSON.
     * Format: {"errors": {"grammar": ["error1", "error2"], "pronunciation": [...], ...}}
     */
    private Map<String, List<FrequencyItem>> parseSpeakingErrors(List<Object[]> reviewRows) {
        Map<String, Map<String, Integer>> errorsByCategory = new HashMap<>();

        for (Object[] row : reviewRows) {
            String reviewJson = row[0] != null ? row[0].toString() : null;
            if (reviewJson == null) continue;

            try {
                JsonNode root = objectMapper.readTree(reviewJson);
                JsonNode errorsNode = root.get("errors");
                if (errorsNode != null && errorsNode.isObject()) {
                    errorsNode.fields().forEachRemaining(entry -> {
                        String category = entry.getKey();
                        JsonNode errArray = entry.getValue();
                        if (errArray != null && errArray.isArray()) {
                            for (JsonNode err : errArray) {
                                String text = err.asText().trim();
                                if (!text.isEmpty()) {
                                    errorsByCategory
                                        .computeIfAbsent(category, k -> new HashMap<>())
                                        .merge(text, 1, Integer::sum);
                                }
                            }
                        }
                    });
                }
            } catch (Exception e) {
                log.warn("Failed to parse speaking errors from review JSON", e);
            }
        }

        Map<String, List<FrequencyItem>> result = new LinkedHashMap<>();
        errorsByCategory.forEach((category, freqMap) -> {
            List<FrequencyItem> items = freqMap.entrySet().stream()
                .sorted(Map.Entry.<String, Integer>comparingByValue().reversed())
                .limit(5)
                .map(e -> FrequencyItem.builder().content(e.getKey()).count(e.getValue()).build())
                .collect(Collectors.toList());
            result.put(category, items);
        });
        return result;
    }

    // ============================================================================================
    // ACTIVITY HEATMAP
    // ============================================================================================

    private Map<LocalDate, Integer> buildActivityHeatmap(Long userId, LocalDateTime from, LocalDateTime to) {
        Map<LocalDate, Integer> heatmap = new LinkedHashMap<>();

        // Grammar exercises
        addDatesToHeatmap(heatmap, nativeQuery(
            "SELECT DATE(learned_at) as d, COUNT(*) FROM grammar_exercise_histories "
            + "WHERE learner_id = :uid" + timeFilter("learned_at", from, to) + " GROUP BY d ORDER BY d",
            userId, from, to));

        // Pronunciation exercises
        addDatesToHeatmap(heatmap, nativeQuery(
            "SELECT DATE(learned_at) as d, COUNT(*) FROM pronunciation_exercise_histories "
            + "WHERE learner_id = :uid" + timeFilter("learned_at", from, to) + " GROUP BY d ORDER BY d",
            userId, from, to));

        // Listening exercises
        addDatesToHeatmap(heatmap, nativeQuery(
            "SELECT DATE(learned_at) as d, COUNT(*) FROM listening_exercise_histories "
            + "WHERE learner_id = :uid" + timeFilter("learned_at", from, to) + " GROUP BY d ORDER BY d",
            userId, from, to));

        // VSTEP section histories
        addDatesToHeatmap(heatmap, nativeQuery(
            "SELECT DATE(start_time) as d, COUNT(*) FROM vstep_section_histories "
            + "WHERE user_id = :uid" + timeFilter("start_time", from, to) + " GROUP BY d ORDER BY d",
            userId, from, to));

        return heatmap;
    }

    private void addDatesToHeatmap(Map<LocalDate, Integer> heatmap, List<Object[]> rows) {
        for (Object[] row : rows) {
            LocalDate date = toLocalDate(row[0]);
            int count = toInt(row[1]);
            if (date != null) {
                heatmap.merge(date, count, Integer::sum);
            }
        }
    }

    // ============================================================================================
    // HELPER: NATIVE QUERY EXECUTION
    // ============================================================================================

    private String timeFilter(String column, LocalDateTime from, LocalDateTime to) {
        StringBuilder sb = new StringBuilder();
        if (from != null) {
            sb.append(" AND ").append(column).append(" >= :from");
        }
        if (to != null) {
            sb.append(" AND ").append(column).append(" <= :to");
        }
        return sb.toString();
    }

    @SuppressWarnings("unchecked")
    private List<Object[]> nativeQuery(String sql, Long userId, LocalDateTime from, LocalDateTime to) {
        Query q = entityManager.createNativeQuery(sql);
        q.setParameter("uid", userId);
        if (from != null && sql.contains(":from")) {
            q.setParameter("from", from);
        }
        if (to != null && sql.contains(":to")) {
            q.setParameter("to", to);
        }
        return q.getResultList();
    }

    private int countNative(String sql, Long userId, LocalDateTime from, LocalDateTime to) {
        Query q = entityManager.createNativeQuery(sql);
        q.setParameter("uid", userId);
        if (from != null && sql.contains(":from")) {
            q.setParameter("from", from);
        }
        if (to != null && sql.contains(":to")) {
            q.setParameter("to", to);
        }
        Object result = q.getSingleResult();
        return toInt(result);
    }

    private Double doubleNative(String sql, Long userId, LocalDateTime from, LocalDateTime to) {
        Query q = entityManager.createNativeQuery(sql);
        q.setParameter("uid", userId);
        if (from != null && sql.contains(":from")) {
            q.setParameter("from", from);
        }
        if (to != null && sql.contains(":to")) {
            q.setParameter("to", to);
        }
        Object result = q.getSingleResult();
        return result != null ? toDouble(result) : null;
    }

    private Double avgSkillScore(Long userId, String skill, LocalDateTime from, LocalDateTime to) {
        return doubleNative(
            "SELECT AVG(vsh.score) FROM vstep_section_histories vsh "
            + "JOIN vstep_sections vs ON vsh.section_id = vs.id "
            + "WHERE vsh.user_id = :uid AND CAST(vs.skill AS TEXT) = '" + skill + "' "
            + "AND vsh.status = 'COMPLETED'" + timeFilter("vsh.start_time", from, to),
            userId, from, to);
    }

    private List<CategoryStat> categoryStatsNative(String sql, Long userId, 
            LocalDateTime from, LocalDateTime to) {
        List<Object[]> rows = nativeQuery(sql, userId, from, to);
        List<CategoryStat> result = new ArrayList<>();
        for (Object[] row : rows) {
            String name = row[0] != null ? row[0].toString() : "Unknown";
            int total = toInt(row[1]);
            int correct = toInt(row[2]);
            double accuracy = total > 0 ? (double) correct / total * 100 : 0;
            result.add(CategoryStat.builder()
                .name(name)
                .totalAttempts(total)
                .correctCount(correct)
                .accuracyRate(Math.round(accuracy * 100.0) / 100.0)
                .build());
        }
        return result;
    }

    private List<CategoryScoreStat> categoryScoreStatsNative(String sql, Long userId,
            LocalDateTime from, LocalDateTime to) {
        List<Object[]> rows = nativeQuery(sql, userId, from, to);
        List<CategoryScoreStat> result = new ArrayList<>();
        for (Object[] row : rows) {
            String name = row[0] != null ? row[0].toString() : "Unknown";
            int total = toInt(row[1]);
            double avgScore = toDouble(row[2]);
            double bestScore = toDouble(row[3]);
            result.add(CategoryScoreStat.builder()
                .name(name)
                .totalAttempts(total)
                .averageScore(Math.round(avgScore * 100.0) / 100.0)
                .bestScore(bestScore)
                .build());
        }
        return result;
    }

    private List<TimeSeriesPoint> timeSeriesAccuracyNative(String sql, Long userId,
            LocalDateTime from, LocalDateTime to) {
        List<Object[]> rows = nativeQuery(sql, userId, from, to);
        List<TimeSeriesPoint> result = new ArrayList<>();
        for (Object[] row : rows) {
            LocalDate date = toLocalDate(row[0]);
            int total = toInt(row[1]);
            int correct = toInt(row[2]);
            double accuracy = total > 0 ? (double) correct / total * 100 : 0;
            if (date != null) {
                result.add(TimeSeriesPoint.builder()
                    .date(date)
                    .totalAttempts(total)
                    .accuracyRate(Math.round(accuracy * 100.0) / 100.0)
                    .build());
            }
        }
        return result;
    }

    private List<TimeSeriesScorePoint> timeSeriesScoreNative(String sql, Long userId,
            LocalDateTime from, LocalDateTime to) {
        List<Object[]> rows = nativeQuery(sql, userId, from, to);
        List<TimeSeriesScorePoint> result = new ArrayList<>();
        for (Object[] row : rows) {
            LocalDate date = toLocalDate(row[0]);
            double avgScore = toDouble(row[1]);
            int total = toInt(row[2]);
            if (date != null) {
                result.add(TimeSeriesScorePoint.builder()
                    .date(date)
                    .averageScore(Math.round(avgScore * 100.0) / 100.0)
                    .totalAttempts(total)
                    .build());
            }
        }
        return result;
    }

    private List<ScoreHistoryPoint> scoreHistoryNative(String sql, Long userId,
            LocalDateTime from, LocalDateTime to) {
        List<Object[]> rows = nativeQuery(sql, userId, from, to);
        List<ScoreHistoryPoint> result = new ArrayList<>();
        for (Object[] row : rows) {
            LocalDateTime date = toLocalDateTime(row[0]);
            double score = toDouble(row[1]);
            String name = row[2] != null ? row[2].toString() : "";
            if (date != null) {
                result.add(ScoreHistoryPoint.builder()
                    .date(date)
                    .score(score)
                    .testName(name)
                    .build());
            }
        }
        return result;
    }

    // ============================================================================================
    // HELPER: WEAK/STRONG CLASSIFICATION
    // ============================================================================================

    private void classifyAreas(List<CategoryStat> stats, String category,
            List<WeakStrongAreaItem> weak, List<WeakStrongAreaItem> strong) {
        for (CategoryStat s : stats) {
            if (s.getTotalAttempts() >= 3) { // Minimum attempts for meaningful classification
                if (s.getAccuracyRate() < WEAK_THRESHOLD) {
                    weak.add(WeakStrongAreaItem.builder()
                        .category(category).name(s.getName())
                        .score(s.getAccuracyRate()).totalAttempts(s.getTotalAttempts())
                        .build());
                } else if (s.getAccuracyRate() >= STRONG_THRESHOLD) {
                    strong.add(WeakStrongAreaItem.builder()
                        .category(category).name(s.getName())
                        .score(s.getAccuracyRate()).totalAttempts(s.getTotalAttempts())
                        .build());
                }
            }
        }
    }

    private void classifyScoreAreas(List<CategoryScoreStat> stats, String category,
            List<WeakStrongAreaItem> weak, List<WeakStrongAreaItem> strong) {
        for (CategoryScoreStat s : stats) {
            if (s.getTotalAttempts() >= 3) {
                if (s.getAverageScore() < WEAK_THRESHOLD) {
                    weak.add(WeakStrongAreaItem.builder()
                        .category(category).name(s.getName())
                        .score(s.getAverageScore()).totalAttempts(s.getTotalAttempts())
                        .build());
                } else if (s.getAverageScore() >= STRONG_THRESHOLD) {
                    strong.add(WeakStrongAreaItem.builder()
                        .category(category).name(s.getName())
                        .score(s.getAverageScore()).totalAttempts(s.getTotalAttempts())
                        .build());
                }
            }
        }
    }

    private List<WeakStrongAreaItem> classifyAndReturn(List<CategoryStat> stats, String category) {
        List<WeakStrongAreaItem> weak = new ArrayList<>();
        List<WeakStrongAreaItem> strong = new ArrayList<>();
        classifyAreas(stats, category, weak, strong);
        return weak;
    }

    private List<WeakStrongAreaItem> classifyStrongAndReturn(List<CategoryStat> stats, String category) {
        List<WeakStrongAreaItem> weak = new ArrayList<>();
        List<WeakStrongAreaItem> strong = new ArrayList<>();
        classifyAreas(stats, category, weak, strong);
        return strong;
    }

    // ============================================================================================
    // HELPER: TYPE CONVERSIONS
    // ============================================================================================

    private int toInt(Object obj) {
        if (obj == null) return 0;
        if (obj instanceof Number) return ((Number) obj).intValue();
        return Integer.parseInt(obj.toString());
    }

    private double toDouble(Object obj) {
        if (obj == null) return 0.0;
        if (obj instanceof Number) return ((Number) obj).doubleValue();
        return Double.parseDouble(obj.toString());
    }

    /** Round to 2 decimal places. */
    private double round2(double value) {
        return Math.round(value * 100.0) / 100.0;
    }

    /** Round nullable Double to 2 decimal places. */
    private Double round2Nullable(Double value) {
        return value != null ? Math.round(value * 100.0) / 100.0 : null;
    }

    private LocalDate toLocalDate(Object obj) {
        if (obj == null) return null;
        if (obj instanceof java.sql.Date) return ((java.sql.Date) obj).toLocalDate();
        if (obj instanceof java.util.Date) {
            return new java.sql.Date(((java.util.Date) obj).getTime()).toLocalDate();
        }
        if (obj instanceof LocalDate) return (LocalDate) obj;
        if (obj instanceof Timestamp) return ((Timestamp) obj).toLocalDateTime().toLocalDate();
        return LocalDate.parse(obj.toString());
    }

    private LocalDateTime toLocalDateTime(Object obj) {
        if (obj == null) return null;
        if (obj instanceof Timestamp) return ((Timestamp) obj).toLocalDateTime();
        if (obj instanceof LocalDateTime) return (LocalDateTime) obj;
        if (obj instanceof java.util.Date) {
            return new Timestamp(((java.util.Date) obj).getTime()).toLocalDateTime();
        }
        return LocalDateTime.parse(obj.toString());
    }
}
