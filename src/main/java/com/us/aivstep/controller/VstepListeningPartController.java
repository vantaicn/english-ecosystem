package com.us.aivstep.controller;

import com.us.aivstep.dto.vstep.CreateListeningPartRequest;
import com.us.aivstep.dto.vstep.ListeningPartDetailResponse;
import com.us.aivstep.dto.vstep.ListeningPartListResponse;
import com.us.aivstep.dto.vstep.UpdateListeningPartRequest;
import com.us.aivstep.service.VstepListeningPartService;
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
 * REST controller for VSTEP Listening Part operations.
 */
@RestController
@RequestMapping("/api/v1/vstep-listening-parts")
@RequiredArgsConstructor
@Tag(name = "VSTEP Listening Parts", description = "APIs for managing VSTEP listening parts")
public class VstepListeningPartController {

    private final VstepListeningPartService listeningPartService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create a new listening part",
            description = "Creates a new listening part for a VSTEP section. Admin only.",
            responses = {
                @ApiResponse(
                            responseCode = "201",
                            description = "Listening part created successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ListeningPartDetailResponse.class))),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> createListeningPart(
            @Valid @RequestBody CreateListeningPartRequest request
    ) {
        ListeningPartDetailResponse response = listeningPartService.createListeningPart(request);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Listening part created successfully");
        body.put("data", response);

        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }

    @GetMapping
    @Operation(
            summary = "Get all listening parts",
            description = "Retrieves a paginated list of listening parts with optional filters",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Listening parts retrieved successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ListeningPartListResponse.class))),
                @ApiResponse(responseCode = "401", description = "Not authenticated")
            }
    )
    public ResponseEntity<Map<String, Object>> getAllListeningParts(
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

        Page<ListeningPartDetailResponse> partsPage = listeningPartService.getAllListeningParts(sectionId, pageable);
        ListeningPartListResponse response = ListeningPartListResponse.fromPage(partsPage);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Listening parts retrieved successfully");
        body.put("data", response);

        return ResponseEntity.ok(body);
    }

    @GetMapping("/{id}")
    @Operation(
            summary = "Get a listening part by ID",
            description = "Retrieves a single listening part by its ID",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Listening part retrieved successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ListeningPartDetailResponse.class))),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "404", description = "Listening part not found")
            }
    )
    public ResponseEntity<Map<String, Object>> getListeningPartById(
            @Parameter(description = "Listening part ID")
            @PathVariable Long id
    ) {
        ListeningPartDetailResponse response = listeningPartService.getListeningPartById(id);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Listening part retrieved successfully");
        body.put("data", response);

        return ResponseEntity.ok(body);
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update a listening part",
            description = "Updates an existing listening part. Admin only.",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Listening part updated successfully",
                            content = @Content(
                                    schema = @Schema(implementation = ListeningPartDetailResponse.class))),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Listening part not found")
            }
    )
    public ResponseEntity<Map<String, Object>> updateListeningPart(
            @Parameter(description = "Listening part ID")
            @PathVariable Long id,

            @Valid @RequestBody UpdateListeningPartRequest request
    ) {
        ListeningPartDetailResponse response = listeningPartService.updateListeningPart(id, request);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Listening part updated successfully");
        body.put("data", response);

        return ResponseEntity.ok(body);
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Delete a listening part",
            description = "Deletes a listening part (hard delete). Admin only.",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Listening part deleted successfully"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Listening part not found")
            }
    )
    public ResponseEntity<Map<String, Object>> deleteListeningPart(
            @Parameter(description = "Listening part ID")
            @PathVariable Long id
    ) {
        listeningPartService.deleteListeningPart(id);

        Map<String, Object> body = new HashMap<>();
        body.put("message", "Listening part deleted successfully");
        body.put("data", null);

        return ResponseEntity.ok(body);
    }
}
