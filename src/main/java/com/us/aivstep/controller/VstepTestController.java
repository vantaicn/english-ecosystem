package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.TEST_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_UPDATE_SUCCESS;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.vstep.CreateVstepTestRequest;
import com.us.aivstep.dto.vstep.CreateVstepTestResponse;
import com.us.aivstep.dto.vstep.UpdateVstepTestRequest;
import com.us.aivstep.dto.vstep.VstepTestDetailResponse;
import com.us.aivstep.dto.vstep.VstepTestListResponse;
import com.us.aivstep.service.VstepTestService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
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
 * Controller for VSTEP test management operations.
 */
@RestController
@RequestMapping("/api/v1/vstep-tests")
@Tag(name = "03. VSTEP Tests", description = "APIs for VSTEP test management")
public class VstepTestController {

    private final VstepTestService vstepTestService;

    public VstepTestController(VstepTestService vstepTestService) {
        this.vstepTestService = vstepTestService;
    }

    /**
     * Create a new VSTEP test with sections.
     */
    @Operation(summary = "Create a new VSTEP test",
        description = "Creates a new VSTEP test with all sections (Admin only)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "201", description = "Test created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreateVstepTestResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin only",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> createVstepTest(
        @Valid @RequestBody CreateVstepTestRequest request) {

        Map<String, Object> response = new HashMap<>();
        CreateVstepTestResponse createdTest = vstepTestService.createVstepTest(request);
        
        response.put("message", TEST_CREATE_SUCCESS);
        response.put("data", createdTest);
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }

    /**
     * Get paginated list of VSTEP tests.
     */
    @Operation(summary = "Get all VSTEP tests",
        description = "Retrieves a paginated list of all VSTEP tests (requires authentication)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Tests retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = VstepTestListResponse.class))),
        @ApiResponse(responseCode = "401", description = "Unauthorized - Authentication required",
            content = @Content)
    })
    @PreAuthorize("isAuthenticated()")
    @GetMapping
    public ResponseEntity<?> getAllVstepTests(
        @Parameter(description = "Page number (1-based)", example = "1")
        @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10")
        @RequestParam(defaultValue = "10") Integer size) {

        Map<String, Object> response = new HashMap<>();
        Pageable pageable = PageRequest.of(page - 1, size);
        Long userId = AuthUtil.getCurrentUserId();
        VstepTestListResponse testList = vstepTestService.getAllVstepTests(pageable, userId);
        
        response.put("message", TEST_LIST_SUCCESS);
        response.put("data", testList);
        return ResponseEntity.ok(response);
    }

    /**
     * Get VSTEP test detail by ID (overview with sections).
     */
    @Operation(summary = "Get VSTEP test detail")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Test detail retrieved successfully",
                content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = VstepTestDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Test not found",
                content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized - Authentication required",
                content = @Content)
    })
    @PreAuthorize("isAuthenticated()")
    @GetMapping("/{id}")
    public ResponseEntity<?> getVstepTestById(
        @Parameter(description = "Test ID", required = true)
        @PathVariable Long id) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserId();
        VstepTestDetailResponse testDetail = vstepTestService.getVstepTestById(id, userId);
        
        response.put("message", TEST_DETAIL_SUCCESS);
        response.put("data", testDetail);
        return ResponseEntity.ok(response);
    }

    // @Operation(summary = "Get VSTEP test full details",
    //     description = "Retrieves complete VSTEP test with all sections, parts, and questions")
    // @ApiResponses(value = {
    //     @ApiResponse(responseCode = "200", description = "Full test retrieved successfully",
    //         content = @Content(mediaType = "application/json",
    //             schema = @Schema(implementation = VstepTestDetailResponse.class))),
    //     @ApiResponse(responseCode = "404", description = "Test not found",
    //         content = @Content)
    // })
    // @GetMapping("/{id}/details")
    // public ResponseEntity<?> getVstepTestFull(
    //     @Parameter(description = "Test ID", required = true)
    //     @PathVariable Long id) {

    //     Map<String, Object> resposnse = new HashMap<>();
    //     VstepTestDetailResponse testFull = vstepTestService.getVstepTestFull(id);
        
    //     response.put("message", TEST_DETAIL_SUCCESS);
    //     response.put("data", testFull);
    //     return ResponseEntity.ok(response);
    // }

    /**
     * Update VSTEP test basic information.
     */
    @Operation(summary = "Update VSTEP test",
        description = "Updates VSTEP test basic information (Admin only)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Test updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = VstepTestDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Test not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin only",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PatchMapping("/{testId}")
    public ResponseEntity<?> updateVstepTest(
        @Parameter(description = "Test ID", required = true)
        @PathVariable Long testId,
        @Valid @RequestBody UpdateVstepTestRequest request) {

        Map<String, Object> response = new HashMap<>();
        VstepTestDetailResponse updatedTest = vstepTestService.updateVstepTest(testId, request);
        
        response.put("message", TEST_UPDATE_SUCCESS);
        response.put("data", updatedTest);
        return ResponseEntity.ok(response);
    }

    /**
     * Delete VSTEP test (soft delete).
     */
    @Operation(summary = "Delete VSTEP test",
        description = "Soft delete a VSTEP test (Admin only)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Test deleted successfully"),
        @ApiResponse(responseCode = "404", description = "Test not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin only",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{testId}")
    public ResponseEntity<?> deleteVstepTest(
        @Parameter(description = "Test ID", required = true)
        @PathVariable Long testId) {

        Map<String, Object> response = new HashMap<>();
        vstepTestService.deleteVstepTest(testId);
        
        response.put("message", TEST_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
