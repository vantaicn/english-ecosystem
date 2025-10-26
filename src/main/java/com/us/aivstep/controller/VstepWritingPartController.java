package com.us.aivstep.controller;

import com.us.aivstep.dto.vstep.CreateWritingPartRequest;
import com.us.aivstep.dto.vstep.UpdateWritingPartRequest;
import com.us.aivstep.dto.vstep.WritingPartDetailResponse;
import com.us.aivstep.dto.vstep.WritingPartListResponse;
import com.us.aivstep.service.VstepWritingPartService;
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
 * REST controller for managing VSTEP writing parts.
 */
@RestController
@RequestMapping("/api/v1/vstep-writing-parts")
@RequiredArgsConstructor
@Tag(name = "VSTEP Writing Parts", description = "APIs for managing VSTEP writing parts")
public class VstepWritingPartController {

    private final VstepWritingPartService writingPartService;

    /**
     * Create a new writing part.
     */
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create writing part",
            description = "Create a new writing part (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "201",
                            description = "Writing part created successfully"),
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
    public ResponseEntity<Map<String, Object>> createWritingPart(
            @Valid @RequestBody CreateWritingPartRequest request) {
        WritingPartDetailResponse response = writingPartService.createWritingPart(request);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Writing part created successfully");
        result.put("data", response);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(result);
    }

    /**
     * Get all writing parts with pagination.
     */
    @GetMapping
    @Operation(
            summary = "Get all writing parts",
            description = "Retrieve paginated list of writing parts, optionally filtered by section",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Writing parts retrieved successfully")
            }
    )
    public ResponseEntity<Map<String, Object>> getAllWritingParts(
            @RequestParam(required = false) Long sectionId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "id") String sortBy,
            @RequestParam(defaultValue = "ASC") String sortDir) {
        
        Sort sort = sortDir.equalsIgnoreCase("DESC") 
                ? Sort.by(sortBy).descending() 
                : Sort.by(sortBy).ascending();
        Pageable pageable = PageRequest.of(page, size, sort);
        
        Page<WritingPartDetailResponse> writingParts = 
                writingPartService.getAllWritingParts(sectionId, pageable);
        WritingPartListResponse response = WritingPartListResponse.fromPage(writingParts);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Writing parts retrieved successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Get writing part by ID.
     */
    @GetMapping("/{id}")
    @Operation(
            summary = "Get writing part by ID",
            description = "Retrieve detailed information about a specific writing part",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Writing part retrieved successfully"),
                @ApiResponse(
                            responseCode = "404",
                            description = "Writing part not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> getWritingPartById(@PathVariable Long id) {
        WritingPartDetailResponse response = writingPartService.getWritingPartById(id);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Writing part retrieved successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Update a writing part.
     */
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update writing part",
            description = "Update an existing writing part (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Writing part updated successfully"),
                @ApiResponse(
                            responseCode = "400",
                            description = "Invalid request data",
                            content = @Content),
                @ApiResponse(
                            responseCode = "404",
                            description = "Writing part not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> updateWritingPart(
            @PathVariable Long id,
            @Valid @RequestBody UpdateWritingPartRequest request) {
        WritingPartDetailResponse response = writingPartService.updateWritingPart(id, request);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Writing part updated successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Delete a writing part.
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Delete writing part",
            description = "Delete a writing part by ID (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Writing part deleted successfully"),
                @ApiResponse(
                            responseCode = "404",
                            description = "Writing part not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> deleteWritingPart(@PathVariable Long id) {
        writingPartService.deleteWritingPart(id);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Writing part deleted successfully");
        result.put("data", null);
        
        return ResponseEntity.ok(result);
    }
}
