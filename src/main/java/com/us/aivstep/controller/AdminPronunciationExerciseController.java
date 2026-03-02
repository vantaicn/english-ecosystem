package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_UPDATE_SUCCESS;

import com.us.aivstep.dto.admin.CreatePronunciationExerciseRequest;
import com.us.aivstep.dto.admin.UpdatePronunciationExerciseRequest;
import com.us.aivstep.entity.PronunciationExercise;
import com.us.aivstep.service.PronunciationExerciseService;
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
 * Admin controller for pronunciation exercise CRUD operations.
 */
@RestController
@RequestMapping("/api/v1/admin/pronunciation-exercises")
@Tag(name = "21. Admin Pronunciation Exercise", description = "Admin APIs for pronunciation exercise management")
public class AdminPronunciationExerciseController {

    private final PronunciationExerciseService pronunciationExerciseService;

    public AdminPronunciationExerciseController(PronunciationExerciseService pronunciationExerciseService) {
        this.pronunciationExerciseService = pronunciationExerciseService;
    }

    @Operation(summary = "Get all pronunciation exercises (paginated)",
        description = "Returns a paginated list of all pronunciation exercises. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation exercises retrieved successfully",
            content = @Content(mediaType = "application/json")),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping
    public ResponseEntity<?> getAllExercises(
        @Parameter(description = "Page number (1-based)", required = true)
        @RequestParam(defaultValue = "1") int page,
        @Parameter(description = "Page size", required = true)
        @RequestParam(defaultValue = "10") int size) {

        Map<String, Object> response = new HashMap<>();
        response.put("message", PRONUNCIATION_EXERCISE_LIST_SUCCESS);
        response.put("data", pronunciationExerciseService.getAllForAdmin(page, size));
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Create a pronunciation exercise",
        description = "Creates a new pronunciation exercise. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation exercise created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationExercise.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> createExercise(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Pronunciation exercise creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreatePronunciationExerciseRequest.class))
        )
        @Valid @RequestBody CreatePronunciationExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        PronunciationExercise exercise = pronunciationExerciseService.createExercise(request);

        response.put("message", PRONUNCIATION_EXERCISE_CREATE_SUCCESS);
        response.put("data", exercise);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Update a pronunciation exercise",
        description = "Updates an existing pronunciation exercise by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation exercise updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationExercise.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Pronunciation exercise not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/{id}")
    public ResponseEntity<?> updateExercise(
        @Parameter(description = "Pronunciation Exercise ID", required = true)
        @PathVariable Long id,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Pronunciation exercise update details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdatePronunciationExerciseRequest.class))
        )
        @Valid @RequestBody UpdatePronunciationExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        PronunciationExercise exercise = pronunciationExerciseService.updateExercise(id, request);

        response.put("message", PRONUNCIATION_EXERCISE_UPDATE_SUCCESS);
        response.put("data", exercise);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Delete a pronunciation exercise",
        description = "Deletes a pronunciation exercise by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation exercise deleted successfully",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Pronunciation exercise not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteExercise(
        @Parameter(description = "Pronunciation Exercise ID", required = true)
        @PathVariable Long id) {

        pronunciationExerciseService.deleteExercise(id);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PRONUNCIATION_EXERCISE_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
