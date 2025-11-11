package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_SUBMIT_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_SUMMARY_SUCCESS;

import com.us.aivstep.dto.exercise.PronunciationExerciseListRequest;
import com.us.aivstep.dto.exercise.PronunciationExerciseListResponse;
import com.us.aivstep.dto.exercise.PronunciationExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitPronunciationExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitPronunciationExerciseResponse;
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
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/pronunciation-exercises")
@Tag(name = "Pronunciation Exercise Management", description = "APIs for pronunciation exercise management")
public class PronunciationExerciseController {

    private final PronunciationExerciseService pronunciationExerciseService;

    public PronunciationExerciseController(PronunciationExerciseService pronunciationExerciseService) {
        this.pronunciationExerciseService = pronunciationExerciseService;
    }

    @Operation(summary = "List pronunciation exercises",
        description = "Lists pronunciation exercises by pronunciation ID with pagination")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation exercises retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationExerciseListResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content)
    })
    @PostMapping("/list")
    public ResponseEntity<?> listExercises(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Pronunciation exercise list criteria",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationExerciseListRequest.class))
        )
        @Valid @RequestBody PronunciationExerciseListRequest request) {

        Map<String, Object> response = new HashMap<>();
        PronunciationExerciseListResponse data = pronunciationExerciseService.listExercises(request);

        response.put("message", PRONUNCIATION_EXERCISE_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Submit pronunciation exercise answer",
        description = "Submits an answer for a pronunciation exercise and returns score and review")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Exercise submitted successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = SubmitPronunciationExerciseResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Pronunciation exercise not found",
            content = @Content)
    })
    @PostMapping("/submit")
    public ResponseEntity<?> submitExercise(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Exercise submission data",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = SubmitPronunciationExerciseRequest.class))
        )
        @Valid @RequestBody SubmitPronunciationExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        SubmitPronunciationExerciseResponse data = pronunciationExerciseService.submitExercise(request);

        response.put("message", PRONUNCIATION_EXERCISE_SUBMIT_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get pronunciation exercise summary",
        description = "Gets summary of pronunciation exercises (total, completed) for a specific pronunciation")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Summary retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationExerciseSummaryResponse.class)))
    })
    @GetMapping("/summary/{pronunciationId}")
    public ResponseEntity<?> getSummary(
        @Parameter(description = "Pronunciation ID", required = true)
        @PathVariable Long pronunciationId) {

        Map<String, Object> response = new HashMap<>();
        PronunciationExerciseSummaryResponse data = pronunciationExerciseService.getSummary(pronunciationId);

        response.put("message", PRONUNCIATION_EXERCISE_SUMMARY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}

