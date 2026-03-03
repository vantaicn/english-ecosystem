package com.us.aivstep.controller;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.analytics.FlyersOverallStats;
import com.us.aivstep.dto.analytics.GrammarExerciseStats;
import com.us.aivstep.dto.analytics.ListeningExerciseStats;
import com.us.aivstep.dto.analytics.OverallProfile;
import com.us.aivstep.dto.analytics.PronunciationExerciseStats;
import com.us.aivstep.dto.analytics.UserAnalyticsResponse;
import com.us.aivstep.dto.analytics.VstepOverallStats;
import com.us.aivstep.dto.ai.AnalyticsAiResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.AnalyticsService;
import com.us.aivstep.service.AiAnalysisService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST Controller for user learning analytics and statistics.
 */
@RestController
@RequestMapping("/api/v1/analytics")
@RequiredArgsConstructor
@Tag(name = "10. Analytics", description = "APIs for user learning analytics, statistics, and performance insights")
@SecurityRequirement(name = "BearerAuth")
public class AnalyticsController {

    private final AnalyticsService analyticsService;
    private final AiAnalysisService aiAnalysisService;
    private final JwtUtil jwtUtil;
    private final UserRepository userRepository;

    /**
     * Get full analytics overview across all domains.
     */
    @GetMapping("/overview")
    @Operation(
        summary = "Get full analytics overview",
        description = "Returns comprehensive analytics across all learning domains: "
            + "grammar, pronunciation, listening exercises, and VSTEP exam skills.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Analytics retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getFullAnalytics(
            @Parameter(description = "Start date filter (ISO format: yyyy-MM-dd'T'HH:mm:ss)")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter (ISO format: yyyy-MM-dd'T'HH:mm:ss)")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            @Parameter(description = "Exam type filter (VSTEP or FLYER)")
            @RequestParam(required = false) String type,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        UserAnalyticsResponse response = analyticsService.getFullAnalytics(userId, from, to, type);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Analytics retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get overall learning profile.
     */
    @GetMapping("/profile")
    @Operation(
        summary = "Get overall learning profile",
        description = "Returns summary stats: total exercises, VSTEP scores, streak, "
            + "learning activity heatmap, and skill radar chart.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Profile retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getOverallProfile(
            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        OverallProfile response = analyticsService.getOverallProfile(userId, from, to);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Profile retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get grammar exercise statistics.
     */
    @GetMapping("/grammar")
    @Operation(
        summary = "Get grammar exercise statistics",
        description = "Returns grammar exercise stats: accuracy by level, question type, "
            + "topic, grammar structure, weak/strong areas, and progress over time.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Grammar stats retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getGrammarStats(
            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        GrammarExerciseStats response = analyticsService.getGrammarStats(userId, from, to);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Grammar statistics retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get pronunciation exercise statistics.
     */
    @GetMapping("/pronunciation")
    @Operation(
        summary = "Get pronunciation exercise statistics",
        description = "Returns pronunciation exercise stats: average scores by level, type, "
            + "topic, weak/strong areas, and progress over time.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Pronunciation stats retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getPronunciationStats(
            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        PronunciationExerciseStats response = analyticsService.getPronunciationStats(userId, from, to);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Pronunciation statistics retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get listening exercise statistics.
     */
    @GetMapping("/listening")
    @Operation(
        summary = "Get listening exercise statistics",
        description = "Returns listening exercise stats: accuracy by level, question type, "
            + "topic, weak/strong areas, and progress over time.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Listening stats retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getListeningExerciseStats(
            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        ListeningExerciseStats response = analyticsService.getListeningExerciseStats(userId, from, to);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Listening exercise statistics retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get VSTEP overall exam statistics.
     */
    @GetMapping("/vstep")
    @Operation(
        summary = "Get VSTEP exam statistics",
        description = "Returns VSTEP exam stats for all 4 skills: Listening, Reading, Writing, Speaking. "
            + "Includes score history, criteria breakdown (for W/S), topic analysis, and weak/strong areas.",
        responses = {
            @ApiResponse(responseCode = "200", description = "VSTEP stats retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getVstepStats(
            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        VstepOverallStats response = analyticsService.getVstepStats(userId, from, to);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "VSTEP statistics retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get Flyers overall exam statistics.
     */
    @GetMapping("/flyers")
    @Operation(
        summary = "Get Flyers exam statistics",
        description = "Returns Flyers exam stats for 3 skills: Listening, Reading & Writing, Speaking. "
            + "Includes score history, weak/strong areas, and shield calculations.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Flyers stats retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getFlyersStats(
            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        FlyersOverallStats response = analyticsService.getFlyersStats(userId, from, to);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Flyers statistics retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get VSTEP statistics for a specific skill.
     */
    @GetMapping("/vstep/{skill}")
    @Operation(
        summary = "Get VSTEP statistics for a specific skill",
        description = "Returns detailed VSTEP statistics for one skill. "
            + "Valid skills: listening, reading, writing, speaking.",
        responses = {
            @ApiResponse(responseCode = "200", description = "Skill stats retrieved successfully"),
            @ApiResponse(responseCode = "400", description = "Invalid skill parameter"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getVstepSkillStats(
            @Parameter(description = "VSTEP skill: listening, reading, writing, or speaking")
            @PathVariable String skill,

            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        Object response = analyticsService.getVstepSkillStats(userId, skill, from, to);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "VSTEP " + skill + " statistics retrieved successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    // ======================== AI Analysis Endpoints ========================

    /**
     * Run AI analysis on user's learning statistics.
     */
    @PostMapping("/ai-analysis")
    @Operation(
        summary = "Generate AI-powered learning analysis",
        description = "Collects user statistics, sends to AI for personalized advice, "
            + "SWOT analysis, learning roadmap, and motivation. Result is saved to history.",
        responses = {
            @ApiResponse(responseCode = "200", description = "AI analysis completed successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "500", description = "AI service error")
        }
    )
    public ResponseEntity<Map<String, Object>> runAiAnalysis(
            @Parameter(description = "Start date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime from,

            @Parameter(description = "End date filter")
            @RequestParam(required = false)
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime to,

            @Parameter(description = "Exam type filter (VSTEP or FLYER)")
            @RequestParam(required = false, defaultValue = "VSTEP") String type,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        AnalyticsAiResponse response = aiAnalysisService.analyzeAndAdvise(userId, from, to, type);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "AI analysis completed successfully");
        body.put("data", response);
        return ResponseEntity.ok(body);
    }

    /**
     * Get history of past AI analyses.
     */
    @GetMapping("/ai-analysis/history")
    @Operation(
        summary = "Get AI analysis history",
        description = "Returns past AI analyses for the current user, ordered by most recent first.",
        responses = {
            @ApiResponse(responseCode = "200", description = "History retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getAiAnalysisHistory(
            @Parameter(description = "Maximum number of records to return")
            @RequestParam(defaultValue = "10") int limit,

            HttpServletRequest httpRequest) {

        Long userId = getUserIdFromToken(httpRequest);
        java.util.List<AnalyticsAiResponse> history = aiAnalysisService.getAnalysisHistory(userId, limit);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "AI analysis history retrieved successfully");
        body.put("data", history);
        return ResponseEntity.ok(body);
    }

    // ======================== Helper Methods ========================

    private Long getUserIdFromToken(HttpServletRequest request) {
        String token = request.getHeader("Authorization");
        if (token != null && token.startsWith("Bearer ")) {
            token = token.substring(7);
            String email = jwtUtil.extractUsername(token);
            User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
            return user.getId();
        }
        throw new IllegalStateException("User not authenticated");
    }
}
