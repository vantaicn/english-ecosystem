package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_EXPLAIN_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_SUBMIT_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_EXERCISE_SUMMARY_SUCCESS;

import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.dto.exercise.GrammarExerciseExplainRequest;
import com.us.aivstep.dto.exercise.GrammarExerciseExplainResponse;
import com.us.aivstep.repository.FeatureListRepository;
import com.us.aivstep.dto.exercise.GrammarExerciseListRequest;
import com.us.aivstep.dto.exercise.GrammarExerciseListResponse;
import com.us.aivstep.dto.exercise.GrammarExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseResponse;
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
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/grammar-exercises")
@Tag(name = "15. Grammar Exercise", description = "APIs for grammar exercise management")
public class GrammarExerciseController {

    private static final String FEATURE_CODE_GRAMMAR_EXERCISE_EXPLAIN = "GRAMMAR_EXERCISE_EXPLAIN";

    private final GrammarExerciseService grammarExerciseService;
    private final AiServiceClient aiServiceClient;
    private final FeatureListRepository featureListRepository;

    public GrammarExerciseController(GrammarExerciseService grammarExerciseService,
                                     AiServiceClient aiServiceClient,
                                     FeatureListRepository featureListRepository) {
        this.grammarExerciseService = grammarExerciseService;
        this.aiServiceClient = aiServiceClient;
        this.featureListRepository = featureListRepository;
    }

    @Operation(summary = "List grammar exercises",
        description = "Lists grammar exercises by grammar ID with pagination")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar exercises retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarExerciseListResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content)
    })
    @PostMapping("/list")
    public ResponseEntity<?> listExercises(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Grammar exercise list criteria",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarExerciseListRequest.class))
        )
        @Valid @RequestBody GrammarExerciseListRequest request) {

        Map<String, Object> response = new HashMap<>();
        GrammarExerciseListResponse data = grammarExerciseService.listExercises(request);

        response.put("message", GRAMMAR_EXERCISE_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Submit grammar exercise answer",
        description = "Submits an answer for a grammar exercise and returns correctness")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Exercise submitted successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = SubmitGrammarExerciseResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Grammar exercise not found",
            content = @Content)
    })
    @PostMapping("/submit")
    public ResponseEntity<?> submitExercise(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Exercise submission data",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = SubmitGrammarExerciseRequest.class))
        )
        @Valid @RequestBody SubmitGrammarExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        SubmitGrammarExerciseResponse data = grammarExerciseService.submitExercise(request);

        response.put("message", GRAMMAR_EXERCISE_SUBMIT_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get grammar exercise summary",
        description = "Gets summary of grammar exercises (total, correct, incorrect) for a specific grammar")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Summary retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarExerciseSummaryResponse.class)))
    })
    @GetMapping("/summary/{grammarId}")
    public ResponseEntity<?> getSummary(
        @Parameter(description = "Grammar ID", required = true)
        @PathVariable Long grammarId) {

        Map<String, Object> response = new HashMap<>();
        GrammarExerciseSummaryResponse data = grammarExerciseService.getSummary(grammarId);

        response.put("message", GRAMMAR_EXERCISE_SUMMARY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Explain grammar exercise",
        description = "Gửi question, answer, explanation; AI trả về giải thích chi tiết (summary, detailed_explanation, "
            + "grammar_rules_applied, tip) giúp người học hiểu rõ bài tập.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Explain successful",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarExerciseExplainResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request", content = @Content),
        @ApiResponse(responseCode = "502", description = "AI service error", content = @Content)
    })
    @PostMapping("/explain")
    public ResponseEntity<?> explainExercise(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Question, answer, explanation from the exercise",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarExerciseExplainRequest.class)))
        @Valid @RequestBody GrammarExerciseExplainRequest request) {

        GrammarExerciseExplainResponse data = aiServiceClient.explainGrammarExercise(request);
        featureListRepository.findByCode(FEATURE_CODE_GRAMMAR_EXERCISE_EXPLAIN)
            .ifPresent(f -> data.setTokensUsed(f.getTokenDemand() != null ? f.getTokenDemand() : 0));
        Map<String, Object> response = new HashMap<>();
        response.put("message", GRAMMAR_EXERCISE_EXPLAIN_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}

