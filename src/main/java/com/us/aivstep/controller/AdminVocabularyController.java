package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.VOCABULARY_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.VOCABULARY_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.VOCABULARY_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.VOCABULARY_TOPICS_SUCCESS;
import static com.us.aivstep.constant.Message.VOCABULARY_UPDATE_SUCCESS;

import com.us.aivstep.dto.admin.CreateVocabularyRequest;
import com.us.aivstep.dto.admin.UpdateVocabularyRequest;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.entity.Vocabulary;
import com.us.aivstep.service.VocabularyService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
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
 * Admin controller for vocabulary CRUD operations.
 */
@RestController
@RequestMapping("/api/v1/admin/vocabularies")
@Tag(name = "23. Admin Vocabulary", description = "Admin APIs for vocabulary management")
public class AdminVocabularyController {

    private final VocabularyService vocabularyService;

    public AdminVocabularyController(VocabularyService vocabularyService) {
        this.vocabularyService = vocabularyService;
    }

    @Operation(summary = "Get all vocabularies (paginated)",
        description = "Returns a paginated list of all vocabularies. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabularies retrieved successfully",
            content = @Content(mediaType = "application/json")),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping
    public ResponseEntity<?> getAllVocabularies(
        @Parameter(description = "Page number (1-based)", required = true)
        @RequestParam(defaultValue = "1") int page,
        @Parameter(description = "Page size", required = true)
        @RequestParam(defaultValue = "10") int size) {

        Map<String, Object> response = new HashMap<>();
        response.put("message", VOCABULARY_LIST_SUCCESS);
        response.put("data", vocabularyService.getAllForAdmin(page, size));
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Create a vocabulary",
        description = "Creates a new vocabulary entry. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabulary created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = Vocabulary.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> createVocabulary(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Vocabulary creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreateVocabularyRequest.class))
        )
        @Valid @RequestBody CreateVocabularyRequest request) {

        Map<String, Object> response = new HashMap<>();
        Vocabulary vocabulary = vocabularyService.createVocabulary(request);

        response.put("message", VOCABULARY_CREATE_SUCCESS);
        response.put("data", vocabulary);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Update a vocabulary",
        description = "Updates an existing vocabulary by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabulary updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = Vocabulary.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Vocabulary not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/{id}")
    public ResponseEntity<?> updateVocabulary(
        @Parameter(description = "Vocabulary ID", required = true)
        @PathVariable Long id,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Vocabulary update details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdateVocabularyRequest.class))
        )
        @Valid @RequestBody UpdateVocabularyRequest request) {

        Map<String, Object> response = new HashMap<>();
        Vocabulary vocabulary = vocabularyService.updateVocabulary(id, request);

        response.put("message", VOCABULARY_UPDATE_SUCCESS);
        response.put("data", vocabulary);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Delete a vocabulary",
        description = "Deletes a vocabulary by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabulary deleted successfully",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Vocabulary not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteVocabulary(
        @Parameter(description = "Vocabulary ID", required = true)
        @PathVariable Long id) {

        vocabularyService.deleteVocabulary(id);
        Map<String, Object> response = new HashMap<>();
        response.put("message", VOCABULARY_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get all vocabulary topics",
        description = "Returns a list of all topics with type VOCABULARY. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabulary topics retrieved successfully",
            content = @Content(mediaType = "application/json")),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/topics")
    public ResponseEntity<?> getVocabularyTopics() {
        Map<String, Object> response = new HashMap<>();
        List<Topic> topics = vocabularyService.getVocabularyTopics();
        response.put("message", VOCABULARY_TOPICS_SUCCESS);
        response.put("data", topics);
        return ResponseEntity.ok(response);
    }
}
