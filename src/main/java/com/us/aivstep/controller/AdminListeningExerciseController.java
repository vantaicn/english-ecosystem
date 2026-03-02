package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_UPDATE_SUCCESS;

import com.us.aivstep.dto.admin.CreateListeningExerciseRequest;
import com.us.aivstep.dto.admin.UpdateListeningExerciseRequest;
import com.us.aivstep.entity.ListeningExercise;
import com.us.aivstep.service.ListeningExerciseService;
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
 * Admin controller for listening exercise CRUD operations.
 */
@RestController
@RequestMapping("/api/v1/admin/listening-exercises")
@Tag(name = "22. Admin Listening Exercise", description = "Admin APIs for listening exercise management")
public class AdminListeningExerciseController {

    private final ListeningExerciseService listeningExerciseService;

    public AdminListeningExerciseController(ListeningExerciseService listeningExerciseService) {
        this.listeningExerciseService = listeningExerciseService;
    }

    @Operation(summary = "Get all listening exercises (paginated)",
        description = "Returns a paginated list of all listening exercises. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Listening exercises retrieved successfully",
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
        response.put("message", LISTENING_EXERCISE_LIST_SUCCESS);
        response.put("data", listeningExerciseService.getAllForAdmin(page, size));
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Create a listening exercise",
        description = "Creates a new listening exercise. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Listening exercise created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = ListeningExercise.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> createExercise(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Listening exercise creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreateListeningExerciseRequest.class))
        )
        @Valid @RequestBody CreateListeningExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        ListeningExercise exercise = listeningExerciseService.createExercise(request);

        response.put("message", LISTENING_EXERCISE_CREATE_SUCCESS);
        response.put("data", exercise);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Update a listening exercise",
        description = "Updates an existing listening exercise by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Listening exercise updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = ListeningExercise.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Listening exercise not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/{id}")
    public ResponseEntity<?> updateExercise(
        @Parameter(description = "Listening Exercise ID", required = true)
        @PathVariable Long id,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Listening exercise update details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdateListeningExerciseRequest.class))
        )
        @Valid @RequestBody UpdateListeningExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        ListeningExercise exercise = listeningExerciseService.updateExercise(id, request);

        response.put("message", LISTENING_EXERCISE_UPDATE_SUCCESS);
        response.put("data", exercise);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Delete a listening exercise",
        description = "Deletes a listening exercise by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Listening exercise deleted successfully",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Listening exercise not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteExercise(
        @Parameter(description = "Listening Exercise ID", required = true)
        @PathVariable Long id) {

        listeningExerciseService.deleteExercise(id);
        Map<String, Object> response = new HashMap<>();
        response.put("message", LISTENING_EXERCISE_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
