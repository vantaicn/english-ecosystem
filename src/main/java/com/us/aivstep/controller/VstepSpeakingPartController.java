package com.us.aivstep.controller;

import com.us.aivstep.dto.vstep.CreateSpeakingPartRequest;
import com.us.aivstep.dto.vstep.SpeakingPartDetailResponse;
import com.us.aivstep.dto.vstep.SpeakingPartListResponse;
import com.us.aivstep.dto.vstep.UpdateSpeakingPartRequest;
import com.us.aivstep.service.VstepSpeakingPartService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST controller for managing VSTEP speaking parts.
 */
@RestController
@RequestMapping("/api/v1/vstep-speaking-parts")
@RequiredArgsConstructor
@Tag(name = "VSTEP Speaking Parts", description = "APIs for managing VSTEP speaking parts")
public class VstepSpeakingPartController {

    private final VstepSpeakingPartService speakingPartService;

    /**
     * Create a new speaking part.
     */
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create speaking part",
            description = "Create a new speaking part (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "201",
                            description = "Speaking part created successfully"),
                @ApiResponse(
                            responseCode = "400",
                            description = "Invalid request data",
                            content = @Content),
                @ApiResponse(
                            responseCode = "404",
                            description = "Section not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> createSpeakingPart(
            @Valid @RequestBody CreateSpeakingPartRequest request) {
        SpeakingPartDetailResponse response = speakingPartService.createSpeakingPart(request);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Speaking part created successfully");
        result.put("data", response);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(result);
    }

    /**
     * Get all speaking parts with pagination.
     */
    @GetMapping
    @Operation(
            summary = "Get all speaking parts",
            description = "Retrieve paginated list of speaking parts, optionally filtered by section",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Speaking parts retrieved successfully")
            }
    )
    public ResponseEntity<Map<String, Object>> getAllSpeakingParts(
            @RequestParam(required = false) Long sectionId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "id") String sortBy,
            @RequestParam(defaultValue = "ASC") String sortDir) {
        
        Sort sort = sortDir.equalsIgnoreCase("DESC") 
                ? Sort.by(sortBy).descending() 
                : Sort.by(sortBy).ascending();
        Pageable pageable = PageRequest.of(page, size, sort);
        
        Page<SpeakingPartDetailResponse> speakingParts = 
                speakingPartService.getAllSpeakingParts(sectionId, pageable);
        SpeakingPartListResponse response = SpeakingPartListResponse.fromPage(speakingParts);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Speaking parts retrieved successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Get speaking part by ID.
     */
    @GetMapping("/{id}")
    @Operation(
            summary = "Get speaking part by ID",
            description = "Retrieve detailed information about a specific speaking part",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Speaking part retrieved successfully"),
                @ApiResponse(
                            responseCode = "404",
                            description = "Speaking part not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> getSpeakingPartById(@PathVariable Long id) {
        SpeakingPartDetailResponse response = speakingPartService.getSpeakingPartById(id);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Speaking part retrieved successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Update a speaking part.
     */
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update speaking part",
            description = "Update an existing speaking part (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Speaking part updated successfully"),
                @ApiResponse(
                            responseCode = "400",
                            description = "Invalid request data",
                            content = @Content),
                @ApiResponse(
                            responseCode = "404",
                            description = "Speaking part not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> updateSpeakingPart(
            @PathVariable Long id,
            @Valid @RequestBody UpdateSpeakingPartRequest request) {
        SpeakingPartDetailResponse response = speakingPartService.updateSpeakingPart(id, request);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Speaking part updated successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Delete a speaking part.
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Delete speaking part",
            description = "Delete a speaking part by ID (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Speaking part deleted successfully"),
                @ApiResponse(
                            responseCode = "404",
                            description = "Speaking part not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> deleteSpeakingPart(@PathVariable Long id) {
        speakingPartService.deleteSpeakingPart(id);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Speaking part deleted successfully");
        result.put("data", null);
        
        return ResponseEntity.ok(result);
    }
}
