package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.TEST_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.TEST_UPDATE_SUCCESS;

import com.us.aivstep.dto.flyer.CreateFlyerTestRequest;
import com.us.aivstep.dto.flyer.CreateFlyerTestResponse;
import com.us.aivstep.dto.flyer.FlyerTestDetailResponse;
import com.us.aivstep.dto.flyer.FlyerTestListResponse;
import com.us.aivstep.dto.flyer.UpdateFlyerTestRequest;
import com.us.aivstep.service.FlyerTestService;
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
 * Controller for Flyer test management operations.
 */
@RestController
@RequestMapping("/api/v1/flyer-tests")
@Tag(name = "Flyer Tests", description = "APIs for Flyer test management")
public class FlyerTestController {

    private final FlyerTestService flyerTestService;

    public FlyerTestController(FlyerTestService flyerTestService) {
        this.flyerTestService = flyerTestService;
    }

    /**
     * Create a new Flyer test with sections.
     */
    @Operation(summary = "Create a new Flyer test",
        description = "Creates a new Flyer test with all sections (Admin only)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "201", description = "Test created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreateFlyerTestResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin only",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> createFlyerTest(
        @Valid @RequestBody CreateFlyerTestRequest request) {

        Map<String, Object> response = new HashMap<>();
        CreateFlyerTestResponse createdTest = flyerTestService.createFlyerTest(request);
        
        response.put("message", TEST_CREATE_SUCCESS);
        response.put("data", createdTest);
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }

    /**
     * Get paginated list of Flyer tests.
     */
    @Operation(summary = "Get all Flyer tests",
        description = "Retrieves a paginated list of all Flyer tests")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Tests retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = FlyerTestListResponse.class)))
    })
    @GetMapping
    public ResponseEntity<?> getAllFlyerTests(
        @Parameter(description = "Page number (1-based)", example = "1")
        @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10")
        @RequestParam(defaultValue = "10") Integer size) {

        Map<String, Object> response = new HashMap<>();
        Pageable pageable = PageRequest.of(page - 1, size);
        FlyerTestListResponse testList = flyerTestService.getAllFlyerTests(pageable);
        
        response.put("message", TEST_LIST_SUCCESS);
        response.put("data", testList);
        return ResponseEntity.ok(response);
    }

    /**
     * Get Flyer test detail by ID (overview with sections).
     */
    @Operation(summary = "Get Flyer test detail",
        description = "Retrieves Flyer test with general information and sections list")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Test detail retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = FlyerTestDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Test not found",
            content = @Content)
    })
    @GetMapping("/{id}")
    public ResponseEntity<?> getFlyerTestById(
        @Parameter(description = "Test ID", required = true)
        @PathVariable Long id) {

        Map<String, Object> response = new HashMap<>();
        FlyerTestDetailResponse testDetail = flyerTestService.getFlyerTestById(id);
        
        response.put("message", TEST_DETAIL_SUCCESS);
        response.put("data", testDetail);
        return ResponseEntity.ok(response);
    }

    /**
     * Get Flyer test full details (with all questions).
     */
    @Operation(summary = "Get Flyer test full details",
        description = "Retrieves complete Flyer test with all sections, parts, and questions")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Full test retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = FlyerTestDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Test not found",
            content = @Content)
    })
    @GetMapping("/{id}/details")
    public ResponseEntity<?> getFlyerTestFull(
        @Parameter(description = "Test ID", required = true)
        @PathVariable Long id) {

        Map<String, Object> response = new HashMap<>();
        FlyerTestDetailResponse testFull = flyerTestService.getFlyerTestFull(id);
        
        response.put("message", TEST_DETAIL_SUCCESS);
        response.put("data", testFull);
        return ResponseEntity.ok(response);
    }

    /**
     * Update Flyer test basic information.
     */
    @Operation(summary = "Update Flyer test",
        description = "Updates Flyer test basic information (Admin only)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Test updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = FlyerTestDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Test not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin only",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PatchMapping("/{testId}")
    public ResponseEntity<?> updateFlyerTest(
        @Parameter(description = "Test ID", required = true)
        @PathVariable Long testId,
        @Valid @RequestBody UpdateFlyerTestRequest request) {

        Map<String, Object> response = new HashMap<>();
        FlyerTestDetailResponse updatedTest = flyerTestService.updateFlyerTest(testId, request);
        
        response.put("message", TEST_UPDATE_SUCCESS);
        response.put("data", updatedTest);
        return ResponseEntity.ok(response);
    }

    /**
     * Delete Flyer test (soft delete).
     */
    @Operation(summary = "Delete Flyer test",
        description = "Soft delete a Flyer test (Admin only)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Test deleted successfully"),
        @ApiResponse(responseCode = "404", description = "Test not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin only",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{testId}")
    public ResponseEntity<?> deleteFlyerTest(
        @Parameter(description = "Test ID", required = true)
        @PathVariable Long testId) {

        Map<String, Object> response = new HashMap<>();
        flyerTestService.deleteFlyerTest(testId);
        
        response.put("message", TEST_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
