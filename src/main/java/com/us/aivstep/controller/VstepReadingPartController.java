package com.us.aivstep.controller;

import com.us.aivstep.dto.vstep.CreateReadingPartRequest;
import com.us.aivstep.dto.vstep.ReadingPartDetailResponse;
import com.us.aivstep.dto.vstep.ReadingPartListResponse;
import com.us.aivstep.dto.vstep.UpdateReadingPartRequest;
import com.us.aivstep.service.VstepReadingPartService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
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
 * REST controller for VSTEP Reading Part operations.
 */
@RestController
@RequestMapping("/api/v1/vstep-reading-parts")
@RequiredArgsConstructor
@Tag(name = "VSTEP Reading Parts", description = "APIs for managing VSTEP reading parts")
public class VstepReadingPartController {

    private final VstepReadingPartService readingPartService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create a new reading part",
            description = "Creates a new reading part for a VSTEP section. Admin only.",
            responses = {
                @ApiResponse(
                            responseCode = "201",
                            description = "Reading part created successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ReadingPartDetailResponse.class))),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> createReadingPart(
            @Valid @RequestBody CreateReadingPartRequest request
    ) {
        ReadingPartDetailResponse response = readingPartService.createReadingPart(request);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Reading part created successfully");
        body.put("data", response);

        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }

    @GetMapping
    @Operation(
            summary = "Get all reading parts",
            description = "Retrieves a paginated list of reading parts with optional filters",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Reading parts retrieved successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ReadingPartListResponse.class))),
                @ApiResponse(responseCode = "401", description = "Not authenticated")
            }
    )
    public ResponseEntity<Map<String, Object>> getAllReadingParts(
            @Parameter(description = "Filter by section ID")
            @RequestParam(name = "section_id", required = false) Long sectionId,

            @Parameter(description = "Page number (0-indexed)")
            @RequestParam(defaultValue = "0") int page,

            @Parameter(description = "Page size")
            @RequestParam(defaultValue = "10") int size,

            @Parameter(description = "Sort by field")
            @RequestParam(name = "sort_by", defaultValue = "id") String sortBy,

            @Parameter(description = "Sort direction (asc/desc)")
            @RequestParam(name = "sort_dir", defaultValue = "asc") String sortDir
    ) {
        Sort.Direction direction = sortDir.equalsIgnoreCase("desc")
                ? Sort.Direction.DESC
                : Sort.Direction.ASC;
        Pageable pageable = PageRequest.of(page, size, Sort.by(direction, sortBy));

        Page<ReadingPartDetailResponse> partsPage = readingPartService.getAllReadingParts(sectionId, pageable);
        ReadingPartListResponse response = ReadingPartListResponse.fromPage(partsPage);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Reading parts retrieved successfully");
        body.put("data", response);

        return ResponseEntity.ok(body);
    }

    @GetMapping("/{id}")
    @Operation(
            summary = "Get a reading part by ID",
            description = "Retrieves a single reading part by its ID",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Reading part retrieved successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ReadingPartDetailResponse.class))),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "404", description = "Reading part not found")
            }
    )
    public ResponseEntity<Map<String, Object>> getReadingPartById(
            @Parameter(description = "Reading part ID")
            @PathVariable Long id
    ) {
        ReadingPartDetailResponse response = readingPartService.getReadingPartById(id);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Reading part retrieved successfully");
        body.put("data", response);

        return ResponseEntity.ok(body);
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update a reading part",
            description = "Updates an existing reading part. Admin only.",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Reading part updated successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ReadingPartDetailResponse.class))),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Reading part not found")
            }
    )
    public ResponseEntity<Map<String, Object>> updateReadingPart(
            @Parameter(description = "Reading part ID")
            @PathVariable Long id,

            @Valid @RequestBody UpdateReadingPartRequest request
    ) {
        ReadingPartDetailResponse response = readingPartService.updateReadingPart(id, request);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Reading part updated successfully");
        body.put("data", response);

        return ResponseEntity.ok(body);
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Delete a reading part",
            description = "Deletes a reading part (hard delete). Admin only.",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Reading part deleted successfully"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Reading part not found")
            }
    )
    public ResponseEntity<Map<String, Object>> deleteReadingPart(
            @Parameter(description = "Reading part ID")
            @PathVariable Long id
    ) {
        readingPartService.deleteReadingPart(id);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Reading part deleted successfully");
        body.put("data", null);

        return ResponseEntity.ok(body);
    }
}
