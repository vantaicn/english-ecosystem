package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_SUBMIT_SUCCESS;
import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_SUMMARY_SUCCESS;

import com.us.aivstep.dto.exercise.ListeningExerciseListRequest;
import com.us.aivstep.dto.exercise.ListeningExerciseListResponse;
import com.us.aivstep.dto.exercise.ListeningExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseResponse;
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
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/listening-exercises")
@Tag(name = "Listening Exercise Management", description = "APIs for listening exercise management")
public class ListeningExerciseController {

    private final ListeningExerciseService listeningExerciseService;

    public ListeningExerciseController(ListeningExerciseService listeningExerciseService) {
        this.listeningExerciseService = listeningExerciseService;
    }

    @Operation(summary = "List listening exercises",
        description = "Lists listening exercises by topic ID with pagination")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Listening exercises retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = ListeningExerciseListResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content)
    })
    @PostMapping("/list")
    public ResponseEntity<?> listExercises(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Listening exercise list criteria",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = ListeningExerciseListRequest.class))
        )
        @Valid @RequestBody ListeningExerciseListRequest request) {

        Map<String, Object> response = new HashMap<>();
        ListeningExerciseListResponse data = listeningExerciseService.listExercises(request);

        response.put("message", LISTENING_EXERCISE_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Submit listening exercise answer",
        description = "Submits an answer for a listening exercise and returns correctness")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Exercise submitted successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = SubmitListeningExerciseResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Listening exercise not found",
            content = @Content)
    })
    @PostMapping("/submit")
    public ResponseEntity<?> submitExercise(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Exercise submission data",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = SubmitListeningExerciseRequest.class))
        )
        @Valid @RequestBody SubmitListeningExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        SubmitListeningExerciseResponse data = listeningExerciseService.submitExercise(request);

        response.put("message", LISTENING_EXERCISE_SUBMIT_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get listening exercise summary",
        description = "Gets summary of listening exercises (total, correct, incorrect) for a specific topic")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Summary retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = ListeningExerciseSummaryResponse.class)))
    })
    @GetMapping("/summary/{topicId}")
    public ResponseEntity<?> getSummary(
        @Parameter(description = "Topic ID", required = true)
        @PathVariable Long topicId) {

        Map<String, Object> response = new HashMap<>();
        ListeningExerciseSummaryResponse data = listeningExerciseService.getSummary(topicId);

        response.put("message", LISTENING_EXERCISE_SUMMARY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}

