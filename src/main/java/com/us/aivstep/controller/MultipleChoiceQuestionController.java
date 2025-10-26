package com.us.aivstep.controller;

import com.us.aivstep.dto.vstep.CreateMultipleChoiceQuestionRequest;
import com.us.aivstep.dto.vstep.MultipleChoiceQuestionDetailResponse;
import com.us.aivstep.dto.vstep.MultipleChoiceQuestionListResponse;
import com.us.aivstep.dto.vstep.UpdateMultipleChoiceQuestionRequest;
import com.us.aivstep.enums.vstep.EMcqType;
import com.us.aivstep.service.MultipleChoiceQuestionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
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
 * REST controller for managing multiple choice questions.
 */
@RestController
@RequestMapping("/api/v1/multiple-choice-questions")
@RequiredArgsConstructor
@Tag(name = "Multiple Choice Questions", description = "APIs for managing VSTEP multiple choice questions")
public class MultipleChoiceQuestionController {

    private final MultipleChoiceQuestionService questionService;

    /**
     * Create a new multiple choice question.
     */
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create multiple choice question",
            description = "Create a new multiple choice question for listening or reading part (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "201",
                            description = "Question created successfully"),
                @ApiResponse(
                            responseCode = "400",
                            description = "Invalid request data",
                            content = @Content),
                @ApiResponse(
                            responseCode = "404",
                            description = "Part not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> createQuestion(
            @Valid @RequestBody CreateMultipleChoiceQuestionRequest request) {
        MultipleChoiceQuestionDetailResponse response = questionService.createQuestion(request);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Question created successfully");
        result.put("data", response);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(result);
    }

    /**
     * Get all questions with pagination and filters.
     */
    @GetMapping
    @Operation(
            summary = "Get all questions",
            description = "Retrieve paginated list of questions, optionally filtered by part ID and/or type",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Questions retrieved successfully")
            }
    )
    public ResponseEntity<Map<String, Object>> getAllQuestions(
            @RequestParam(required = false) Long partId,
            @RequestParam(required = false) EMcqType type,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "questionNumber") String sortBy,
            @RequestParam(defaultValue = "ASC") String sortDir) {
        
        Sort sort = sortDir.equalsIgnoreCase("DESC") 
                ? Sort.by(sortBy).descending() 
                : Sort.by(sortBy).ascending();
        Pageable pageable = PageRequest.of(page, size, sort);
        
        Page<MultipleChoiceQuestionDetailResponse> questions = 
                questionService.getAllQuestions(partId, type, pageable);
        MultipleChoiceQuestionListResponse response = 
                MultipleChoiceQuestionListResponse.fromPage(questions);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Questions retrieved successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Get question by ID.
     */
    @GetMapping("/{id}")
    @Operation(
            summary = "Get question by ID",
            description = "Retrieve detailed information about a specific question",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Question retrieved successfully"),
                @ApiResponse(
                            responseCode = "404",
                            description = "Question not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> getQuestionById(@PathVariable Long id) {
        MultipleChoiceQuestionDetailResponse response = questionService.getQuestionById(id);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Question retrieved successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Update a question.
     */
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update question",
            description = "Update an existing multiple choice question (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Question updated successfully"),
                @ApiResponse(
                            responseCode = "400",
                            description = "Invalid request data",
                            content = @Content),
                @ApiResponse(
                            responseCode = "404",
                            description = "Question not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> updateQuestion(
            @PathVariable Long id,
            @Valid @RequestBody UpdateMultipleChoiceQuestionRequest request) {
        MultipleChoiceQuestionDetailResponse response = questionService.updateQuestion(id, request);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Question updated successfully");
        result.put("data", response);
        
        return ResponseEntity.ok(result);
    }

    /**
     * Delete a question.
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Delete question",
            description = "Delete a multiple choice question by ID (Admin only)",
            responses = {
                @ApiResponse(
                            responseCode = "200",
                            description = "Question deleted successfully"),
                @ApiResponse(
                            responseCode = "404",
                            description = "Question not found",
                            content = @Content)
            }
    )
    public ResponseEntity<Map<String, Object>> deleteQuestion(@PathVariable Long id) {
        questionService.deleteQuestion(id);
        
        Map<String, Object> result = new HashMap<>();
        result.put("message", "Question deleted successfully");
        result.put("data", null);
        
        return ResponseEntity.ok(result);
    }
}
