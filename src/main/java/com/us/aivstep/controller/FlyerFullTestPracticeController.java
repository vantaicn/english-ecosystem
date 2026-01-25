package com.us.aivstep.controller;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestHistoryResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestResultResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestStatusResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.StartFlyerFullTestPracticeRequest;
import com.us.aivstep.dto.flyer.fulltestpractice.StartFlyerFullTestPracticeResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.FlyerFullTestPracticeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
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
 * REST Controller for Flyer full test practice operations.
 */
@RestController
@RequestMapping("/api/flyer-full-test-practice")
@RequiredArgsConstructor
@Tag(name = "10. Flyer Full Test Practice", description = "APIs for full Flyer test practice")
public class FlyerFullTestPracticeController {
    
    private final FlyerFullTestPracticeService fullTestPracticeService;
    private final JwtUtil jwtUtil;
    private final UserRepository userRepository;
    
    /**
     * Start a new full test practice session.
     */
    @PostMapping("/start")
    @Operation(summary = "Start full test practice", 
        description = "Creates a full test history. Frontend will then call "
               + "section practice API for each section.")
    public ResponseEntity<StartFlyerFullTestPracticeResponse> startFullTest(
            @Valid @RequestBody StartFlyerFullTestPracticeRequest request,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        StartFlyerFullTestPracticeResponse response = 
            fullTestPracticeService.startFullTest(request, userId);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }
    
    /**
     * Get full test result with aggregated scores.
     */
    @GetMapping("/{id}/result")
    @Operation(summary = "Get full test result", 
               description = "Retrieves aggregated results from all section histories")
    public ResponseEntity<FlyerFullTestResultResponse> getFullTestResult(
            @Parameter(description = "Full test history ID")
            @PathVariable Long id,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        FlyerFullTestResultResponse response = 
            fullTestPracticeService.getFullTestResult(id, userId);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Get full test status and progress.
     */
    @GetMapping("/{id}/status")
    @Operation(summary = "Get full test status", 
               description = "Shows which sections have been completed and overall progress")
    public ResponseEntity<FlyerFullTestStatusResponse> getFullTestStatus(
            @Parameter(description = "Full test history ID")
            @PathVariable Long id,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        FlyerFullTestStatusResponse response = 
            fullTestPracticeService.getFullTestStatus(id, userId);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Cancel an in-progress full test.
     */
    @DeleteMapping("/{id}")
    @Operation(summary = "Cancel full test", 
               description = "Cancels the full test and all associated in-progress section histories")
    public ResponseEntity<Map<String, Object>> cancelFullTest(
            @Parameter(description = "Full test history ID")
            @PathVariable Long id,
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        fullTestPracticeService.cancelFullTest(id, userId);
        
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("message", "Full test cancelled successfully");
        response.put("fullTestHistoryId", id);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Get paginated history of full test attempts.
     */
    @GetMapping("/history")
    @Operation(summary = "Get full test history", 
               description = "Retrieves paginated list of user's full test attempts")
    public ResponseEntity<FlyerFullTestHistoryResponse> getFullTestHistory(
            @Parameter(description = "Page number (0-indexed)")
            @RequestParam(defaultValue = "0") int page,
            
            @Parameter(description = "Page size")
            @RequestParam(defaultValue = "10") int size,
            
            HttpServletRequest httpRequest) {
        
        Long userId = getUserIdFromToken(httpRequest);
        FlyerFullTestHistoryResponse response = 
            fullTestPracticeService.getFullTestHistory(userId, page, size);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Extract user ID from JWT token.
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
