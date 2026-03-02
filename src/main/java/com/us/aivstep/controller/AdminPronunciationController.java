package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.PRONUNCIATION_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_UPDATE_SUCCESS;

import com.us.aivstep.dto.admin.CreatePronunciationRequest;
import com.us.aivstep.dto.admin.UpdatePronunciationRequest;
import com.us.aivstep.entity.Pronunciation;
import com.us.aivstep.service.PronunciationService;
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
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Admin controller for pronunciation content CRUD operations.
 */
@RestController
@RequestMapping("/api/v1/admin/pronunciations")
@Tag(name = "25. Admin Pronunciation", description = "Admin APIs for pronunciation content management")
public class AdminPronunciationController {

    private final PronunciationService pronunciationService;

    public AdminPronunciationController(PronunciationService pronunciationService) {
        this.pronunciationService = pronunciationService;
    }

    @Operation(summary = "Create a pronunciation",
        description = "Creates a new pronunciation entry. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = Pronunciation.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> createPronunciation(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Pronunciation creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreatePronunciationRequest.class))
        )
        @Valid @RequestBody CreatePronunciationRequest request) {

        Map<String, Object> response = new HashMap<>();
        Pronunciation pronunciation = pronunciationService.createPronunciation(request);

        response.put("message", PRONUNCIATION_CREATE_SUCCESS);
        response.put("data", pronunciation);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Update a pronunciation",
        description = "Updates an existing pronunciation by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = Pronunciation.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Pronunciation not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/{id}")
    public ResponseEntity<?> updatePronunciation(
        @Parameter(description = "Pronunciation ID", required = true)
        @PathVariable Long id,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Pronunciation update details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdatePronunciationRequest.class))
        )
        @Valid @RequestBody UpdatePronunciationRequest request) {

        Map<String, Object> response = new HashMap<>();
        Pronunciation pronunciation = pronunciationService.updatePronunciation(id, request);

        response.put("message", PRONUNCIATION_UPDATE_SUCCESS);
        response.put("data", pronunciation);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Delete a pronunciation",
        description = "Deletes a pronunciation by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation deleted successfully",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Pronunciation not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deletePronunciation(
        @Parameter(description = "Pronunciation ID", required = true)
        @PathVariable Long id) {

        pronunciationService.deletePronunciation(id);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PRONUNCIATION_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
