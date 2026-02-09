package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.TOPIC_LIST_SUCCESS;

import com.us.aivstep.dto.forum.TopicListResponse;
import com.us.aivstep.enums.forum.TopicType;
import com.us.aivstep.service.TopicService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

/**
 * Public API for listing topics by type (no auth required).
 */
@RestController
@RequestMapping("/api/v1/topics")
@Tag(name = "Topics (Public)",
    description = "List all topics by type: VOCABULARY, POST, QUESTION, EXERCISE")
public class PublicTopicController {

    private final TopicService topicService;

    public PublicTopicController(TopicService topicService) {
        this.topicService = topicService;
    }

    @Operation(
        summary = "List all topics (optional by type)",
        description = "Returns all topics. If query param 'type' is provided, filter by that type. "
            + "Valid types: VOCABULARY, POST, QUESTION, EXERCISE. No pagination."
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Topics retrieved successfully",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = TopicListResponse.class)
            )
        ),
        @ApiResponse(responseCode = "400", description = "Invalid type value", content = @Content)
    })
    @GetMapping
    public ResponseEntity<?> listByType(
        @Parameter(description = "Optional. Filter by type: VOCABULARY, POST, QUESTION, EXERCISE. Omit to get all.", example = "VOCABULARY")
        @RequestParam(name = "type", required = false) String type) {

        TopicListResponse data;
        if (type == null || type.isBlank()) {
            data = topicService.listAllTopics();
        } else {
            TopicType topicType;
            try {
                topicType = TopicType.valueOf(type.trim().toUpperCase());
            } catch (IllegalArgumentException e) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Invalid type. Valid values: VOCABULARY, POST, QUESTION, EXERCISE");
            }
            data = topicService.listTopicsByType(topicType);
        }

        Map<String, Object> response = new HashMap<>();
        response.put("message", TOPIC_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
