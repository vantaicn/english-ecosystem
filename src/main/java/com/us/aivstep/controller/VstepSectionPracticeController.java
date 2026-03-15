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
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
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
@Slf4j
@Tag(name = "05. VSTEP Section Practice", description = "APIs for practicing individual VSTEP sections")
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
    
    @Deprecated
    @PostMapping("/{historyId}/submit-base64")
    @Operation(
        summary = "[DEPRECATED] Submit with Base64 audio",
        description = "**DEPRECATED** - Use /{historyId}/submit with FormData instead. "
            + "This endpoint accepts Base64 encoded audio in JSON body.",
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
    public ResponseEntity<Map<String, Object>> submitPracticeBase64(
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
     * Submit section practice answers with FormData.
     * Supports all skills (L, R, W, S). For Speaking, audio files can be uploaded.
     * This is the primary endpoint for submitting practice answers.
     */
    @PostMapping(value = "/{historyId}/submit", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @Operation(
        summary = "Submit section practice answers",
        description = "Submits answers for a section practice session using FormData. "
            + "Send JSON metadata as 'request' part and audio files as 'audioFiles' parts (for Speaking only). "
            + "Audio files should be in the same order as partAnswers in the request.",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Answers submitted successfully",
                content = @Content(schema = @Schema(implementation = SubmitSectionPracticeResponse.class))
                ),
            @ApiResponse(responseCode = "400", description = "Invalid request or file processing error"),
            @ApiResponse(responseCode = "401", description = "Not authenticated"),
            @ApiResponse(responseCode = "404", description = "Session not found")
        }
    )
    public ResponseEntity<Map<String, Object>> submitPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Parameter(description = "JSON request with submit time and part answers (as JSON string)")
            @RequestPart("request") String requestJson,
            
            @Parameter(description = "Audio files for Speaking parts (optional, in order of partAnswers)")
            @RequestPart(value = "audioFiles", required = false) List<MultipartFile> audioFiles,
            
            HttpServletRequest httpRequest) {
        
        try {
            Long userId = getUserIdFromToken(httpRequest);
            
            // Parse JSON request manually to handle any Content-Type
            com.fasterxml.jackson.databind.ObjectMapper objectMapper = 
                new com.fasterxml.jackson.databind.ObjectMapper();
            objectMapper.registerModule(new com.fasterxml.jackson.datatype.jsr310.JavaTimeModule());
            SubmitSectionPracticeRequest request = objectMapper.readValue(
                requestJson, SubmitSectionPracticeRequest.class);
            
            // Map audio files to request parts if provided (for Speaking)
            if (audioFiles != null && !audioFiles.isEmpty()) {
                mapAudioFilesToRequest(request, audioFiles);
            }
            
            // Submit practice using existing service
            SubmitSectionPracticeResponse response = vstepSectionPracticeService.submitPractice(
                historyId, request, userId
            );
            
            Map<String, Object> body = new HashMap<>();
            body.put("message", "Section practice submitted successfully");
            body.put("data", response);
            
            return ResponseEntity.ok(body);
            
        } catch (IOException e) {
            Map<String, Object> errorBody = new HashMap<>();
            errorBody.put("message", "Error processing request: " + e.getMessage());
            errorBody.put("data", null);
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(errorBody);
        }
    }
    
    /**
     * Maps uploaded audio files to the corresponding part answers in the request.
     * Files are mapped by index - first file goes to first partAnswer, etc.
     */
    private void mapAudioFilesToRequest(
            SubmitSectionPracticeRequest request, 
            List<MultipartFile> audioFiles) throws IOException {
        
        List<SubmitSectionPracticeRequest.PartAnswerRequest> partAnswers = request.getPartAnswers();
        
        for (int i = 0; i < Math.min(audioFiles.size(), partAnswers.size()); i++) {
            MultipartFile file = audioFiles.get(i);
            SubmitSectionPracticeRequest.PartAnswerRequest partAnswer = partAnswers.get(i);
            
            if (file != null && !file.isEmpty()) {
                log.info(
                    "Received VSTEP speaking audio upload: partNumber={}, partId={}, originalFilename={}, contentType={}, size={} bytes",
                    partAnswer.getPartNumber(),
                    partAnswer.getPartId(),
                    file.getOriginalFilename(),
                    file.getContentType(),
                    file.getSize()
                );
                String base64 = convertToBase64(file);
                partAnswer.setAudioBase64(base64);
                partAnswer.setAudioMimeType(file.getContentType());
                
                // Set default free text if not provided
                if (partAnswer.getFreeTextAnswer() == null || partAnswer.getFreeTextAnswer().isEmpty()) {
                    partAnswer.setFreeTextAnswer("Audio response for Part " + partAnswer.getPartNumber());
                }
            }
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
