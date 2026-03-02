package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_UPDATE_SUCCESS;

import com.us.aivstep.dto.admin.CreateGrammarExerciseRequest;
import com.us.aivstep.dto.admin.UpdateGrammarExerciseRequest;
import com.us.aivstep.entity.GrammarExercise;
import com.us.aivstep.service.GrammarExerciseService;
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
 * Admin controller for grammar exercise CRUD operations.
 */
@RestController
@RequestMapping("/api/v1/admin/grammar-exercises")
@Tag(name = "20. Admin Grammar Exercise", description = "Admin APIs for grammar exercise management")
public class AdminGrammarExerciseController {

    private final GrammarExerciseService grammarExerciseService;

    public AdminGrammarExerciseController(GrammarExerciseService grammarExerciseService) {
        this.grammarExerciseService = grammarExerciseService;
    }

    @Operation(summary = "Get all grammar exercises (paginated)",
        description = "Returns a paginated list of all grammar exercises. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar exercises retrieved successfully",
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
        response.put("message", GRAMMAR_EXERCISE_LIST_SUCCESS);
        response.put("data", grammarExerciseService.getAllForAdmin(page, size));
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Create a grammar exercise",
        description = "Creates a new grammar exercise. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar exercise created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarExercise.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> createExercise(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Grammar exercise creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreateGrammarExerciseRequest.class))
        )
        @Valid @RequestBody CreateGrammarExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        GrammarExercise exercise = grammarExerciseService.createExercise(request);

        response.put("message", GRAMMAR_EXERCISE_CREATE_SUCCESS);
        response.put("data", exercise);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Update a grammar exercise",
        description = "Updates an existing grammar exercise by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar exercise updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarExercise.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Grammar exercise not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/{id}")
    public ResponseEntity<?> updateExercise(
        @Parameter(description = "Grammar Exercise ID", required = true)
        @PathVariable Long id,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Grammar exercise update details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdateGrammarExerciseRequest.class))
        )
        @Valid @RequestBody UpdateGrammarExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        GrammarExercise exercise = grammarExerciseService.updateExercise(id, request);

        response.put("message", GRAMMAR_EXERCISE_UPDATE_SUCCESS);
        response.put("data", exercise);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Delete a grammar exercise",
        description = "Deletes a grammar exercise by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar exercise deleted successfully",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Grammar exercise not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteExercise(
        @Parameter(description = "Grammar Exercise ID", required = true)
        @PathVariable Long id) {

        grammarExerciseService.deleteExercise(id);
        Map<String, Object> response = new HashMap<>();
        response.put("message", GRAMMAR_EXERCISE_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
