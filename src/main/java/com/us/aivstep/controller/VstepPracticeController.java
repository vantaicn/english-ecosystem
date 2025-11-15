package com.us.aivstep.controller;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.vstep.practice.StartPracticeRequest;
import com.us.aivstep.dto.vstep.practice.StartPracticeResponse;
import com.us.aivstep.dto.vstep.practice.SubmitPracticeRequest;
import com.us.aivstep.dto.vstep.practice.SubmitPracticeResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.VstepPracticeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST Controller for VSTEP practice operations.
 */
@RestController
@RequestMapping("/api/v1/vstep-practice")
@RequiredArgsConstructor
@Tag(name = "VSTEP Practice", description = "APIs for VSTEP practice sessions and exercises")
@SecurityRequirement(name = "bearerAuth")
public class VstepPracticeController {

    private final VstepPracticeService vstepPracticeService;
    private final JwtUtil jwtUtil;
    private final UserRepository userRepository;
    
    /**
     * Start a new VSTEP practice session.
     */
    @PostMapping("/start")
    @Operation(
        summary = "Start a new VSTEP practice session",
        description = "Initiates a new practice session for full test, partial sections, or specific parts",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "Practice session started successfully",
                content = @Content(schema = @Schema(implementation = StartPracticeResponse.class))
                ),
            @ApiResponse(responseCode = "400", description = "Invalid request"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Test not found")
        }
    )
    public ResponseEntity<Map<String, Object>> startPractice(
            @Valid @RequestBody StartPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        StartPracticeResponse response = vstepPracticeService.startPractice(request, userId);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Practice session started successfully");
        body.put("data", response);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Get practice content for a session.
     */
    @GetMapping("/{historyId}/content")
    @Operation(
        summary = "Get practice content",
        description = "Retrieves practice content (questions) for a session with optional filters",
        responses = {
            @ApiResponse(responseCode = "200", description = "Content retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Session not found")
        }
    )
    public ResponseEntity<Map<String, Object>> getPracticeContent(
            @Parameter(description = "History ID") 
            @PathVariable Long historyId,
            
            @Parameter(description = "Filter by skill (L, R, W, S)")
            @RequestParam(required = false) EVstepSkill skill,
            
            @Parameter(description = "Filter by part number")
            @RequestParam(name = "part_number", required = false) Integer partNumber) {
        
        Object content = vstepPracticeService.getPracticeContent(historyId, skill, partNumber);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Practice content retrieved successfully");
        body.put("data", content);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Submit practice answers.
     */
    @PostMapping("/{historyId}/submit")
    @Operation(
        summary = "Submit practice answers",
        description = "Submits answers for a practice session and returns immediate results",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Answers submitted successfully",
                content = @Content(schema = @Schema(implementation = SubmitPracticeResponse.class))
                ),
            @ApiResponse(responseCode = "400", description = "Invalid request"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Session not found")
        }
    )
    public ResponseEntity<Map<String, Object>> submitPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Valid @RequestBody SubmitPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        SubmitPracticeResponse response = vstepPracticeService.submitPractice(
            historyId, request, userId
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Practice submitted successfully");
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get detailed results for a completed practice.
     */
    @GetMapping("/results/{historyId}")
    @Operation(
        summary = "Get detailed practice results",
        description = "Retrieves comprehensive results including scores, reviews, and explanations",
        responses = {
            @ApiResponse(responseCode = "200", description = "Results retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "History not found")
        }
    )
    public ResponseEntity<Map<String, Object>> getDetailedResults(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Parameter(description = "Include AI review")
            @RequestParam(name = "include_review", defaultValue = "true") Boolean includeReview,
            
            @Parameter(description = "Include user answers")
            @RequestParam(name = "include_answers", defaultValue = "true") Boolean includeAnswers,
            
            @Parameter(description = "Include explanations")
            @RequestParam(name = "include_explanations", defaultValue = "true") Boolean includeExplanations,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        Object results = vstepPracticeService.getDetailedResults(
            historyId, includeReview, includeAnswers, includeExplanations, userId
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Results retrieved successfully");
        body.put("data", results);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Cancel an in-progress practice session.
     */
    @DeleteMapping("/{historyId}")
    @Operation(
        summary = "Cancel practice session",
        description = "Cancels an in-progress practice session",
        responses = {
            @ApiResponse(responseCode = "200", description = "Session cancelled successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Session not found")
        }
    )
    public ResponseEntity<Map<String, Object>> cancelPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        vstepPracticeService.cancelPractice(historyId, userId);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Practice session cancelled successfully");
        body.put("data", null);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get practice history list for the authenticated user.
     */
    @GetMapping("/history")
    @Operation(
        summary = "Get practice history",
        description = "Retrieves paginated list of practice history for the authenticated user",
        responses = {
            @ApiResponse(responseCode = "200", description = "History retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getPracticeHistory(
            @Parameter(description = "Page number (0-indexed)")
            @RequestParam(defaultValue = "0") int page,
            
            @Parameter(description = "Page size")
            @RequestParam(defaultValue = "10") int size,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        Object history = vstepPracticeService.getPracticeHistory(userId, page, size);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Practice history retrieved successfully");
        body.put("data", history);
        
        return ResponseEntity.ok(body);
    }
    
    // Helper method to extract user ID from JWT token
    private Long getUserIdFromToken(HttpServletRequest request) {
        String token = request.getHeader("Authorization");
        if (token != null && token.startsWith("Bearer ")) {
            token = token.substring(7);
            String username = jwtUtil.extractUsername(token);
            
            // Get user ID from database using username
            User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
            
            return user.getId();
        }
        throw new IllegalStateException("User not authenticated");
    }
}
