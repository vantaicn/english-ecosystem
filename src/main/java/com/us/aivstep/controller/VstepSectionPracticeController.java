package com.us.aivstep.controller;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeHistoryResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeResultResponse;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.VstepSectionPracticeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

/**
 * REST Controller for VSTEP section practice operations.
 */
@RestController
@RequestMapping("/api/v1/vstep-section-practice")
@RequiredArgsConstructor
@Tag(name = "VSTEP Section Practice", description = "APIs for practicing individual VSTEP sections")
@SecurityRequirement(name = "BearerAuth")
public class VstepSectionPracticeController {

    private final VstepSectionPracticeService vstepSectionPracticeService;
    private final JwtUtil jwtUtil;
    private final UserRepository userRepository;
    
    /**
     * Start a new VSTEP section practice session.
     */
    @PostMapping("/start")
    @Operation(
        summary = "Start a new section practice session",
        description = "Initiates a new practice session for a specific VSTEP section. "
            + "Returns all necessary information including questions for immediate practice.",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "Practice session started successfully with all questions included",
                content = @Content(schema = @Schema(implementation = StartSectionPracticeResponse.class))
                ),
            @ApiResponse(responseCode = "400", description = "Invalid request"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Section not found")
        }
    )
    public ResponseEntity<Map<String, Object>> startPractice(
                @Valid @RequestBody StartSectionPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        StartSectionPracticeResponse response = vstepSectionPracticeService.startPractice(request, userId);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Section practice started successfully");
        body.put("data", response);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Submit section practice answers.
     */
    @PostMapping("/{historyId}/submit")
    @Operation(
        summary = "Submit section practice answers",
        description = "Submits answers for a section practice session and returns immediate results",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Answers submitted successfully",
                content = @Content(schema = @Schema(implementation = SubmitSectionPracticeResponse.class))
                ),
            @ApiResponse(responseCode = "400", description = "Invalid request"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Session not found")
        }
    )
    public ResponseEntity<Map<String, Object>> submitPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Valid @RequestBody SubmitSectionPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        SubmitSectionPracticeResponse response = vstepSectionPracticeService.submitPractice(
            historyId, request, userId
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Section practice submitted successfully");
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get detailed results for a completed section practice.
     */
    @GetMapping("/results/{historyId}")
    @Operation(
        summary = "Get detailed section practice results",
        description = "Retrieves comprehensive results including questions, "
            + "answers, correct answers, scores and reviews",
        responses = {
            @ApiResponse(responseCode = "200", description = "Results retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "History not found")
        }
    )
    public ResponseEntity<Map<String, Object>> getDetailedResults(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        SectionPracticeResultResponse results = vstepSectionPracticeService.getDetailedResults(
            historyId, userId
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Results retrieved successfully");
        body.put("data", results);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Cancel an in-progress section practice session.
     */
    @DeleteMapping("/{historyId}")
    @Operation(
        summary = "Cancel section practice session",
        description = "Cancels an in-progress section practice session",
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
        vstepSectionPracticeService.cancelPractice(historyId, userId);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Section practice session cancelled successfully");
        body.put("data", null);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Submit speaking practice with audio file uploads (FOR TESTING ONLY).
     * This endpoint accepts audio files instead of base64 strings for easier Swagger testing.
     */
    @PostMapping(value = "/{historyId}/submit-speaking-with-files", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @Operation(
        summary = "[TEST ONLY] Submit speaking practice with audio files",
        description = "**FOR TESTING ONLY** - Submits speaking answers using audio file uploads instead of base64. "
            + "Upload audio files for each part. Files will be converted to base64 internally.",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Speaking answers submitted successfully",
                content = @Content(schema = @Schema(implementation = SubmitSectionPracticeResponse.class))
                ),
            @ApiResponse(responseCode = "400", description = "Invalid request or missing audio files"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Session not found")
        }
    )
    public ResponseEntity<Map<String, Object>> submitSpeakingWithFiles(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Parameter(description = "Audio file for Part 1")
            @RequestPart("part1Audio") MultipartFile part1Audio,
            
            @Parameter(description = "Part 1 ID")
            @RequestParam("part1Id") Long part1Id,
            
            @Parameter(description = "Audio file for Part 2")
            @RequestPart("part2Audio") MultipartFile part2Audio,
            
            @Parameter(description = "Part 2 ID")
            @RequestParam("part2Id") Long part2Id,
            
            @Parameter(description = "Audio file for Part 3")
            @RequestPart("part3Audio") MultipartFile part3Audio,
            
            @Parameter(description = "Part 3 ID")
            @RequestParam("part3Id") Long part3Id,
            
            HttpServletRequest httpRequest) {
        
        try {
            Long userId = getUserIdFromToken(httpRequest);
            
            // Convert audio files to base64
            List<SubmitSectionPracticeRequest.PartAnswerRequest> partAnswers = new ArrayList<>();
            
            // Part 1
            String part1Base64 = convertToBase64(part1Audio);
            partAnswers.add(SubmitSectionPracticeRequest.PartAnswerRequest.builder()
                .partNumber(1)
                .partId(part1Id)
                .freeTextAnswer("Audio response for Part 1")
                .audioBase64(part1Base64)
                .audioMimeType(part1Audio.getContentType())
                .build());
            
            // Part 2
            String part2Base64 = convertToBase64(part2Audio);
            partAnswers.add(SubmitSectionPracticeRequest.PartAnswerRequest.builder()
                .partNumber(2)
                .partId(part2Id)
                .freeTextAnswer("Audio response for Part 2")
                .audioBase64(part2Base64)
                .audioMimeType(part2Audio.getContentType())
                .build());
            
            // Part 3
            String part3Base64 = convertToBase64(part3Audio);
            partAnswers.add(SubmitSectionPracticeRequest.PartAnswerRequest.builder()
                .partNumber(3)
                .partId(part3Id)
                .freeTextAnswer("Audio response for Part 3")
                .audioBase64(part3Base64)
                .audioMimeType(part3Audio.getContentType())
                .build());
            
            // Build submit request
            SubmitSectionPracticeRequest request = SubmitSectionPracticeRequest.builder()
                .submitTime(LocalDateTime.now())
                .partAnswers(partAnswers)
                .build();
            
            // Submit practice
            SubmitSectionPracticeResponse response = vstepSectionPracticeService.submitPractice(
                historyId, request, userId
            );
            
            Map<String, Object> body = new HashMap<>();
            body.put("message", "Speaking practice submitted successfully (files converted to base64)");
            body.put("data", response);
            
            return ResponseEntity.ok(body);
            
        } catch (IOException e) {
            Map<String, Object> errorBody = new HashMap<>();
            errorBody.put("message", "Error processing audio files: " + e.getMessage());
            errorBody.put("data", null);
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(errorBody);
        }
    }
    
    /**
     * Get section practice history list for the authenticated user.
     */
    @GetMapping("/history")
    @Operation(
        summary = "Get section practice history",
        description = "Retrieves list of section practice history for the authenticated user",
        responses = {
            @ApiResponse(responseCode = "200", description = "History retrieved successfully"),
            @ApiResponse(responseCode = "401", description = "Not authenticated")
        }
    )
    public ResponseEntity<Map<String, Object>> getPracticeHistory(
            @Parameter(description = "Filter by section ID (optional)")
            @RequestParam(name = "section_id", required = false) Long sectionId,
            
            @Parameter(description = "Page number (0-indexed)")
            @RequestParam(defaultValue = "0") int page,
            
            @Parameter(description = "Page size")
            @RequestParam(defaultValue = "10") int size,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        SectionPracticeHistoryResponse history = vstepSectionPracticeService.getPracticeHistory(
            userId, sectionId, page, size
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Section practice history retrieved successfully");
        body.put("data", history);
        
        return ResponseEntity.ok(body);
    }
    
    // Helper method to extract user ID from JWT token
    private Long getUserIdFromToken(HttpServletRequest request) {
        String token = request.getHeader("Authorization");
        if (token != null && token.startsWith("Bearer ")) {
            token = token.substring(7);
            String email = jwtUtil.extractUsername(token);
            
            // Get user ID from database using email
            User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
            
            return user.getId();
        }
        throw new IllegalStateException("User not authenticated");
    }
    
    // Helper method to convert MultipartFile to base64 string
    private String convertToBase64(MultipartFile file) throws IOException {
        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("Audio file is required");
        }
        
        byte[] fileBytes = file.getBytes();
        return Base64.getEncoder().encodeToString(fileBytes);
    }
}
