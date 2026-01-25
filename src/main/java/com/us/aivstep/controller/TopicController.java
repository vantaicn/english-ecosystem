package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.TOPIC_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.TOPIC_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.TOPIC_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.TOPIC_UPDATE_SUCCESS;

import com.us.aivstep.dto.forum.CreateTopicRequest;
import com.us.aivstep.dto.forum.TopicListResponse;
import com.us.aivstep.dto.forum.TopicResponse;
import com.us.aivstep.dto.forum.UpdateTopicRequest;
import com.us.aivstep.service.TopicService;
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
 * Controller for topic management operations (Admin only).
 */
@RestController
@RequestMapping("/api/v1/admin/topics")
@Tag(name = "19. Topic Management", description = "APIs for topic management (Admin only)")
public class TopicController {

    private final TopicService topicService;

    public TopicController(TopicService topicService) {
        this.topicService = topicService;
    }

    /**
     * Lists all topics with pagination (Admin only).
     */
    @Operation(summary = "List all topics",
        description = "Retrieves a paginated list of all topics. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Topics retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = TopicListResponse.class))),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping
    public ResponseEntity<?> listTopics(
        @Parameter(description = "Page number (1-based)", example = "1")
        @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10")
        @RequestParam(defaultValue = "10") Integer size) {

        Map<String, Object> response = new HashMap<>();
        TopicListResponse topicList = topicService.listTopics(page, size);

        response.put("message", TOPIC_LIST_SUCCESS);
        response.put("data", topicList);
        return ResponseEntity.ok(response);
    }

    /**
     * Creates a new topic (Admin only).
     */
    @Operation(summary = "Create a new topic",
        description = "Creates a new topic with the provided name and type. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Topic created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = TopicResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data or topic already exists",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping
    public ResponseEntity<?> addTopic(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Topic creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreateTopicRequest.class))
        )
        @Valid @RequestBody CreateTopicRequest request) {

        Map<String, Object> response = new HashMap<>();
        TopicResponse topicResponse = topicService.addTopic(request);

        response.put("message", TOPIC_CREATE_SUCCESS);
        response.put("data", topicResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates an existing topic (Admin only).
     */
    @Operation(summary = "Update a topic",
        description = "Updates an existing topic by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Topic updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = TopicResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data or topic already exists",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Topic not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/{topicId}")
    public ResponseEntity<?> editTopic(
        @Parameter(description = "Topic ID", required = true, example = "1")
        @PathVariable Long topicId,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Topic update details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdateTopicRequest.class))
        )
        @Valid @RequestBody UpdateTopicRequest request) {

        Map<String, Object> response = new HashMap<>();
        TopicResponse topicResponse = topicService.editTopic(topicId, request);

        response.put("message", TOPIC_UPDATE_SUCCESS);
        response.put("data", topicResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Deletes a topic by ID (Admin only).
     */
    @Operation(summary = "Delete a topic",
        description = "Deletes a topic by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Topic deleted successfully",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Topic not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @DeleteMapping("/{topicId}")
    public ResponseEntity<?> deleteTopic(
        @Parameter(description = "Topic ID", required = true, example = "1")
        @PathVariable Long topicId) {

        topicService.deleteTopic(topicId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", TOPIC_DELETE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}

