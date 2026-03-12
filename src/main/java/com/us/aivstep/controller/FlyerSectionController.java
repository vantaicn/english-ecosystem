package com.us.aivstep.controller;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.flyer.FlyerSectionAdminDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.dto.flyer.FlyerSectionOverviewResponse;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.service.FlyerSectionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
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
            
            @Parameter(description = "Filter by user status: all | completed | not_started")
            @RequestParam(required = false) String status,
            
            @Parameter(description = "Search by name (case-insensitive)")
            @RequestParam(required = false) String search,
            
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
                skill, testId, standalone, status, search, pageable, userId
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_LIST_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get a Flyer section by ID.
     * Returns basic section info with user attempt history.
     *
     * @param id section ID
     * @return section detail response with user histories
     */
    @GetMapping("/{id}")
    @Operation(
            summary = "Get a Flyer section by ID",
            description = "Retrieves a single Flyer section by its ID with basic info and user attempt history.",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Section retrieved successfully",
                        content = @Content(schema = @Schema(implementation = FlyerSectionOverviewResponse.class))
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> getFlyerSectionById(
            @Parameter(description = "Section ID")
            @PathVariable Long id
    ) {
        // Get userId from authenticated user
        Long userId = AuthUtil.getCurrentUserId();
        
        FlyerSectionDetailResponse response = flyerSectionService.getFlyerSectionById(id, userId);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get Flyer section details with questions and correct answers.
     * Admin only endpoint.
     *
     * @param id section ID
     * @return detailed section info including answers
     */
    @GetMapping("/{id}/detail-with-answers")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Get Flyer section detail with answers",
            description = "Retrieves full section details including questions, answer choices, and correct answers. Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Section detail retrieved successfully",
                        content = @Content(schema = @Schema(implementation = FlyerSectionAdminDetailResponse.class))
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> getSectionDetailWithAnswers(
            @Parameter(description = "Section ID")
            @PathVariable Long id
    ) {
        FlyerSectionAdminDetailResponse response = flyerSectionService.getSectionDetailWithAnswers(id);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    

}
