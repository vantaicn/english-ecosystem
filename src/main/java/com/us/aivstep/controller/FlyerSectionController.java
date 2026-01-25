package com.us.aivstep.controller;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.flyer.CreateFlyerSectionRequest;
import com.us.aivstep.dto.flyer.CreateFlyerSectionResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.dto.flyer.UpdateFlyerSectionRequest;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.service.FlyerSectionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST Controller for Flyer Section management.
 * Provides endpoints for creating, reading, updating, and deleting Flyer sections.
 */
@RestController
@RequestMapping("/api/v1/flyer-sections")
@RequiredArgsConstructor
@Tag(name = "08. Flyer Sections", description = "APIs for managing Flyer sections (standalone or within tests)")
@SecurityRequirement(name = "BearerAuth")
public class FlyerSectionController {
    
    private final FlyerSectionService flyerSectionService;
    
    /**
     * Create a new Flyer section.
     * Admin only endpoint.
     *
     * @param request the section creation request
     * @return response containing created section details
     */
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create a new Flyer section",
            description = "Creates a new standalone Flyer section or attaches to an existing test. Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "201",
                        description = "Section created successfully",
                        content = @Content(schema = @Schema(implementation = CreateFlyerSectionResponse.class))
                    ),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Test not found (if testId provided)")
            }
    )
    public ResponseEntity<Map<String, Object>> createFlyerSection(
            @Valid @RequestBody CreateFlyerSectionRequest request
    ) {
        CreateFlyerSectionResponse response = flyerSectionService.createFlyerSection(request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", response.getMessage());
        body.put("data", response.getSection());
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Get all Flyer sections with optional filters.
     * Supports pagination and filtering by skill, test ID, and standalone status.
     *
     * @param skill optional skill filter (S, L, RW)
     * @param testId optional test ID filter
     * @param standalone optional standalone filter
     * @param page page number (0-indexed)
     * @param size page size
     * @param sortBy sort field (default: id)
     * @param sortDir sort direction (asc/desc, default: asc)
     * @return paginated list of sections
     */
    @GetMapping
    @Operation(
            summary = "Get all Flyer sections",
            description = "Retrieves a paginated list of Flyer sections with optional filters",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Sections retrieved successfully",
                        content = @Content(schema = @Schema(implementation = FlyerSectionListResponse.class))
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated")
            }
    )
    public ResponseEntity<Map<String, Object>> getAllFlyerSections(
            @Parameter(description = "Filter by skill (S, L, RW)")
            @RequestParam(required = false) EFlyerSkill skill,
            
            @Parameter(description = "Filter by test ID")
            @RequestParam(name = "test_id", required = false) Long testId,
            
            @Parameter(description = "Filter by standalone status (true for standalone sections only)")
            @RequestParam(required = false) Boolean standalone,
            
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
        
        // Get userId from authenticated user
        Long userId = AuthUtil.getCurrentUserId();
        
        FlyerSectionListResponse response = flyerSectionService.getAllFlyerSections(
                skill, testId, standalone, pageable, userId
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_LIST_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get a Flyer section by ID.
     * Supports optional filtering of parts by part numbers.
     *
     * @param id section ID
     * @param partNumbers optional list of part numbers to include (e.g., 1,2,3). 
     *                    If not provided, returns section info without parts.
     * @param includeAnswers whether to include answers (default: true).
     *                       Set to false for practice mode.
     * @return section detail response with requested parts
     */
    @GetMapping("/{id}")
    @Operation(
            summary = "Get a Flyer section by ID",
            description = "Retrieves a single Flyer section by its ID. "
                    + "Use part_numbers parameter to specify which parts to include (e.g., part_numbers=1,2,3). "
                    + "Use include_answers=false for practice mode (hides correct answers). "
                    + "If part_numbers not provided, returns section info without detailed parts.",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Section retrieved successfully",
                        content = @Content(schema = @Schema(implementation = FlyerSectionDetailResponse.class))
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> getFlyerSectionById(
            @Parameter(description = "Section ID")
            @PathVariable Long id,
            
            @Parameter(description = "Comma-separated list of part numbers to include (e.g., 1,2,3). "
                    + "Omit to get section info without parts.")
            @RequestParam(name = "part_numbers", required = false) List<Integer> partNumbers,
            
            @Parameter(description = "Include answers in response (default: true). "
                    + "Set to false for practice mode to hide correct answers.")
            @RequestParam(name = "include_answers", required = false, defaultValue = "true") Boolean includeAnswers
    ) {
        // Get userId from authenticated user
        Long userId = AuthUtil.getCurrentUserId();
        
        Object response = flyerSectionService.getFlyerSectionById(id, partNumbers, includeAnswers, userId);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Update a Flyer section.
     * Admin only endpoint.
     *
     * @param id section ID
     * @param request the section update request
     * @return updated section details
     */
    @PatchMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update a Flyer section",
            description = "Updates an existing Flyer section. Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Section updated successfully",
                        content = @Content(schema = @Schema(implementation = FlyerSectionDetailResponse.class))
                    ),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Section or test not found")
            }
    )
    public ResponseEntity<Map<String, Object>> updateFlyerSection(
            @Parameter(description = "Section ID")
            @PathVariable Long id,
            
            @Valid @RequestBody UpdateFlyerSectionRequest request
    ) {
        FlyerSectionDetailResponse response = flyerSectionService.updateFlyerSection(id, request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_UPDATE_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Delete a Flyer section.
     * Admin only endpoint.
     *
     * @param id section ID
     * @return success message
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Delete a Flyer section",
            description = "Deletes a Flyer section (hard delete). Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Section deleted successfully"
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> deleteFlyerSection(
            @Parameter(description = "Section ID")
            @PathVariable Long id
    ) {
        flyerSectionService.deleteFlyerSection(id);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DELETE_SUCCESS);
        body.put("data", null);
        
        return ResponseEntity.ok(body);
    }
}
