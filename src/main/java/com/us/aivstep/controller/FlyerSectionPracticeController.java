package com.us.aivstep.controller;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeHistoryResponse;
import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeResultResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerListeningPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerReadingWritingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSpeakingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerListeningPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerListeningPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerReadingWritingPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerReadingWritingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSpeakingPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSpeakingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSpeakingPracticeResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.FlyerSectionPracticeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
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
 * REST Controller for Flyer section practice operations.
 */
@RestController
@RequestMapping("/api/flyer-section-practice")
@RequiredArgsConstructor
@Slf4j
@Tag(name = "09. Flyer Section Practice", description = "APIs for Flyer section practice")
public class FlyerSectionPracticeController {
    
    private final FlyerSectionPracticeService sectionPracticeService;
    private final JwtUtil jwtUtil;
    private final UserRepository userRepository;
    
    /**
     * Start a new Flyer section practice session.
     * @deprecated Use skill-specific endpoints instead
     */
    @Deprecated
    @PostMapping("/start")
    @Operation(summary = "Start section practice (deprecated)", 
               description = "Creates a section practice session and returns questions. "
                   + "DEPRECATED: Use /start-listening, /start-reading-writing, or /start-speaking instead")
    public ResponseEntity<StartFlyerSectionPracticeResponse> startPractice(
            @Valid @RequestBody StartFlyerSectionPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        StartFlyerSectionPracticeResponse response = 
            sectionPracticeService.startPractice(request, userId);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }
    
    /**
     * Start Flyer Listening practice session.
     */
    @PostMapping("/start-listening")
    @Operation(summary = "Start Listening practice", 
               description = "Creates a Listening practice session with optimized structure")
    public ResponseEntity<StartFlyerListeningPracticeResponse> startListeningPractice(
            @Valid @RequestBody StartFlyerSectionPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        StartFlyerListeningPracticeResponse response = 
            sectionPracticeService.startListeningPractice(request, userId);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }
    
    /**
     * Start Flyer Reading & Writing practice session.
     */
    @PostMapping("/start-reading-writing")
    @Operation(summary = "Start Reading & Writing practice", 
               description = "Creates a Reading & Writing practice session with optimized structure")
    public ResponseEntity<StartFlyerReadingWritingPracticeResponse> startReadingWritingPractice(
            @Valid @RequestBody StartFlyerSectionPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        StartFlyerReadingWritingPracticeResponse response = 
            sectionPracticeService.startReadingWritingPractice(request, userId);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }
    
    /**
     * Start Flyer Speaking practice session.
     */
    @PostMapping("/start-speaking")
    @Operation(summary = "Start Speaking practice", 
               description = "Creates a Speaking practice session with optimized structure")
    public ResponseEntity<StartFlyerSpeakingPracticeResponse> startSpeakingPractice(
            @Valid @RequestBody StartFlyerSectionPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        StartFlyerSpeakingPracticeResponse response = 
            sectionPracticeService.startSpeakingPractice(request, userId);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }
    
    /**
     * [DEPRECATED] Submit section practice answers with FormData.
     * Use skill-specific endpoints instead: /submit-listening, /submit-reading-writing, or /submit-speaking
     */
    @Deprecated
    @PostMapping(value = "/{historyId}/submit", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @Operation(summary = "[DEPRECATED] Submit practice answers (generic)", 
               description = "DEPRECATED - Use skill-specific endpoints instead for better type safety and clearer responses.")
    public ResponseEntity<SubmitFlyerSectionPracticeResponse> submitPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Parameter(description = "JSON request with submit time and part answers (as JSON string)")
            @RequestPart("request") String requestJson,
            
            @Parameter(description = "Audio files for Speaking parts (optional)")
            @RequestPart(value = "audioFiles", required = false) List<MultipartFile> audioFiles,
            
            HttpServletRequest httpRequest) {
        
        try {
            Long userId = getUserIdFromToken(httpRequest);
            
            // Parse JSON request manually to handle any Content-Type
            com.fasterxml.jackson.databind.ObjectMapper objectMapper = 
                new com.fasterxml.jackson.databind.ObjectMapper();
            objectMapper.registerModule(new com.fasterxml.jackson.datatype.jsr310.JavaTimeModule());
            SubmitFlyerSectionPracticeRequest request = objectMapper.readValue(
                requestJson, SubmitFlyerSectionPracticeRequest.class);
            
            // Map audio files to request parts if provided (for Speaking)
            if (audioFiles != null && !audioFiles.isEmpty()) {
                mapAudioFilesToRequest(request, audioFiles);
            }
            
            SubmitFlyerSectionPracticeResponse response = 
                sectionPracticeService.submitPractice(historyId, request, userId);
            
            return ResponseEntity.ok(response);
            
        } catch (IOException e) {
            throw new IllegalStateException("Error processing request: " + e.getMessage(), e);
        }
    }
    
    @Deprecated
    @PostMapping("/{historyId}/submit-base64")
    @Operation(summary = "[DEPRECATED] Submit with Base64 audio", 
               description = "DEPRECATED - Use /{historyId}/submit with FormData instead.")
    public ResponseEntity<SubmitFlyerSectionPracticeResponse> submitPracticeBase64(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Valid @RequestBody SubmitFlyerSectionPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        SubmitFlyerSectionPracticeResponse response = 
            sectionPracticeService.submitPractice(historyId, request, userId);
        
        return ResponseEntity.ok(response);
    }
    
    // ========== SKILL-SPECIFIC SUBMIT ENDPOINTS ==========
    
    @PostMapping("/{historyId}/submit-listening")
    @Operation(summary = "Submit Listening practice", 
               description = "Submit answers for Listening section practice")
    public ResponseEntity<SubmitFlyerListeningPracticeResponse> submitListeningPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Parameter(description = "Listening practice submission")
            @Valid @RequestBody SubmitFlyerListeningPracticeRequest request,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        SubmitFlyerListeningPracticeResponse response = 
            sectionPracticeService.submitListeningPractice(historyId, request, userId);
        
        return ResponseEntity.ok(response);
    }
    
    @PostMapping("/{historyId}/submit-reading-writing")
    @Operation(summary = "Submit Reading & Writing practice", 
               description = "Submit answers for Reading & Writing section practice")
    public ResponseEntity<SubmitFlyerReadingWritingPracticeResponse> submitReadingWritingPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Parameter(description = "Reading & Writing practice submission")
            @Valid @RequestBody SubmitFlyerReadingWritingPracticeRequest request,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        SubmitFlyerReadingWritingPracticeResponse response = 
            sectionPracticeService.submitReadingWritingPractice(historyId, request, userId);
        
        return ResponseEntity.ok(response);
    }
    
    @PostMapping(value = "/{historyId}/submit-speaking", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @Operation(summary = "Submit Speaking practice", 
               description = "Submit answers for Speaking section practice with audio recordings")
    public ResponseEntity<SubmitFlyerSpeakingPracticeResponse> submitSpeakingPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            @Parameter(description = "Practice submission data as JSON string")
            @RequestPart(value = "data") String requestJson,
            
            @Parameter(description = "Audio files for speaking answers (optional)")
            @RequestPart(value = "audioFiles", required = false) List<MultipartFile> audioFiles,
            
            HttpServletRequest httpRequest) {
        
        try {
            Long userId = getUserIdFromToken(httpRequest);
            
            com.fasterxml.jackson.databind.ObjectMapper objectMapper = 
                new com.fasterxml.jackson.databind.ObjectMapper();
            objectMapper.registerModule(new com.fasterxml.jackson.datatype.jsr310.JavaTimeModule());
            SubmitFlyerSpeakingPracticeRequest request = objectMapper.readValue(
                requestJson, SubmitFlyerSpeakingPracticeRequest.class);
            
            // Map audio files to request parts if provided
            if (audioFiles != null && !audioFiles.isEmpty()) {
                mapAudioFilesToSpeakingRequest(request, audioFiles);
            }
            
            SubmitFlyerSpeakingPracticeResponse response = 
                sectionPracticeService.submitSpeakingPractice(historyId, request, userId);
            
            return ResponseEntity.ok(response);
            
        } catch (IOException e) {
            throw new IllegalStateException("Error processing request: " + e.getMessage(), e);
        }
    }
    
    /**
     * Maps uploaded audio files to the corresponding part answers in the request.
     */
    private void mapAudioFilesToRequest(
            SubmitFlyerSectionPracticeRequest request, 
            List<MultipartFile> audioFiles) throws IOException {
        
        List<SubmitFlyerSectionPracticeRequest.PartAnswerRequest> partAnswers = request.getPartAnswers();
        
        for (int i = 0; i < Math.min(audioFiles.size(), partAnswers.size()); i++) {
            MultipartFile file = audioFiles.get(i);
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer = partAnswers.get(i);
            
            if (file != null && !file.isEmpty()) {
                log.info(
                    "Received Flyer generic speaking audio upload: partNumber={}, partId={}, originalFilename={}, contentType={}, size={} bytes",
                    partAnswer.getPartNumber(),
                    partAnswer.getPartId(),
                    file.getOriginalFilename(),
                    file.getContentType(),
                    file.getSize()
                );
                String base64 = convertToBase64(file);
                partAnswer.setAudioBase64(base64);
                partAnswer.setAudioMimeType(file.getContentType());
                
                if (partAnswer.getFreeTextAnswer() == null || partAnswer.getFreeTextAnswer().isEmpty()) {
                    partAnswer.setFreeTextAnswer("Audio response for Part " + partAnswer.getPartNumber());
                }
            }
        }
    }
    
    /**
     * Maps uploaded audio files to Speaking request part answers.
     */
    private void mapAudioFilesToSpeakingRequest(
            SubmitFlyerSpeakingPracticeRequest request, 
            List<MultipartFile> audioFiles) throws IOException {
        
        List<SubmitFlyerSpeakingPracticeRequest.SpeakingPartAnswer> partAnswers = request.getPartAnswers();
        
        for (int i = 0; i < Math.min(audioFiles.size(), partAnswers.size()); i++) {
            MultipartFile file = audioFiles.get(i);
            SubmitFlyerSpeakingPracticeRequest.SpeakingPartAnswer partAnswer = partAnswers.get(i);
            
            if (file != null && !file.isEmpty()) {
                log.info(
                    "Received Flyer speaking audio upload: partNumber={}, partId={}, originalFilename={}, contentType={}, size={} bytes",
                    partAnswer.getPartNumber(),
                    partAnswer.getPartId(),
                    file.getOriginalFilename(),
                    file.getContentType(),
                    file.getSize()
                );
                String base64 = convertToBase64(file);
                partAnswer.setAudioBase64(base64);
                partAnswer.setAudioMimeType(file.getContentType());
                
                if (partAnswer.getFreeTextAnswer() == null || partAnswer.getFreeTextAnswer().isEmpty()) {
                    partAnswer.setFreeTextAnswer("Audio response");
                }
            }
        }
    }
    
    /**
     * Converts a MultipartFile to Base64 string.
     */
    private String convertToBase64(MultipartFile file) throws IOException {
        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("Audio file is required");
        }
        byte[] fileBytes = file.getBytes();
        return Base64.getEncoder().encodeToString(fileBytes);
    }
    
    /**
     * Get detailed results for a completed section practice.
     */
    @GetMapping("/{historyId}/results")
    @Operation(summary = "Get detailed results", 
               description = "Retrieves detailed results including correct answers")
    public ResponseEntity<FlyerSectionPracticeResultResponse> getDetailedResults(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        FlyerSectionPracticeResultResponse response = 
            sectionPracticeService.getDetailedResults(historyId, userId);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Cancel an in-progress section practice session.
     */
    @DeleteMapping("/{historyId}")
    @Operation(summary = "Cancel practice", 
               description = "Cancels an in-progress practice session")
    public ResponseEntity<Map<String, Object>> cancelPractice(
            @Parameter(description = "History ID")
            @PathVariable Long historyId,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        sectionPracticeService.cancelPractice(historyId, userId);
        
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("message", "Practice cancelled successfully");
        response.put("historyId", historyId);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Get section practice history list for the authenticated user.
     */
    @GetMapping("/history")
    @Operation(summary = "Get practice history", 
               description = "Retrieves paginated list of user's practice attempts")
    public ResponseEntity<FlyerSectionPracticeHistoryResponse> getPracticeHistory(
            @Parameter(description = "Filter by section ID (optional)")
            @RequestParam(required = false) Long sectionId,
            
            @Parameter(description = "Page number (0-indexed)")
            @RequestParam(defaultValue = "0") int page,
            
            @Parameter(description = "Page size")
            @RequestParam(defaultValue = "10") int size,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        FlyerSectionPracticeHistoryResponse response = 
            sectionPracticeService.getPracticeHistory(userId, sectionId, page, size);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Helper method to extract user ID from JWT token.
     */
    private Long getUserIdFromToken(HttpServletRequest request) {
        String token = request.getHeader("Authorization");
        if (token != null && token.startsWith("Bearer ")) {
            token = token.substring(7);
            String email = jwtUtil.extractUsername(token);
            
            User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
            
            return user.getId();
        }
        throw new IllegalStateException("Missing or invalid authorization token");
    }
}
