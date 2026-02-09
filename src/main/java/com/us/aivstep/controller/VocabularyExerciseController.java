package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.VOCABULARY_EXERCISE_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.VOCABULARY_EXERCISE_SUBMIT_SUCCESS;
import static com.us.aivstep.constant.Message.VOCABULARY_EXERCISE_SUMMARY_SUCCESS;

import com.us.aivstep.dto.exercise.SubmitVocabularyExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitVocabularyExerciseResponse;
import com.us.aivstep.dto.exercise.VocabularyExerciseListRequest;
import com.us.aivstep.dto.exercise.VocabularyExerciseListResponse;
import com.us.aivstep.dto.exercise.VocabularyExerciseSummaryResponse;
import com.us.aivstep.service.VocabularyExerciseService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.ExampleObject;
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
@RequestMapping("/api/v1/vocabulary-exercises")
@Tag(name = "14. Vocabulary Exercise",
    description = "APIs for vocabulary exercise management with 3 types: REWRITE_WORD, MATCH_COLUMNS, MULTIPLE_CHOICE")
public class VocabularyExerciseController {

    private final VocabularyExerciseService vocabularyExerciseService;

    public VocabularyExerciseController(VocabularyExerciseService vocabularyExerciseService) {
        this.vocabularyExerciseService = vocabularyExerciseService;
    }

    @Operation(
        summary = "List vocabulary exercises",
        description = "Lists vocabulary exercises by topic IDs with pagination and priority sorting. "
            + "topic_ids: list of topic IDs to include. "
            + "Priority: 1. Exercises not done yet, 2. Exercises done longest ago, 3. Sort by id for not done. "
            + "Supports filtering by question_type: REWRITE_WORD, MATCH_COLUMNS, MULTIPLE_CHOICE, or 'all'.",
        requestBody = @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Vocabulary exercise list criteria",
            required = true,
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = VocabularyExerciseListRequest.class),
                examples = {
                    @ExampleObject(
                        name = "List all types (single topic)",
                        value = "{\n"
                            + "  \"topic_ids\": [1],\n"
                            + "  \"question_type\": \"all\",\n"
                            + "  \"page\": 1,\n"
                            + "  \"size\": 10\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "Multiple topics",
                        value = "{\n"
                            + "  \"topic_ids\": [1, 2, 3],\n"
                            + "  \"question_type\": \"REWRITE_WORD\",\n"
                            + "  \"page\": 1,\n"
                            + "  \"size\": 10\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "Filter by MULTIPLE_CHOICE",
                        value = "{\n"
                            + "  \"topic_ids\": [1, 2],\n"
                            + "  \"question_type\": \"MULTIPLE_CHOICE\",\n"
                            + "  \"page\": 1,\n"
                            + "  \"size\": 10\n"
                            + "}"
                    )
                }
            )
        )
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Vocabulary exercises retrieved successfully",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = VocabularyExerciseListResponse.class),
                examples = {
                    @ExampleObject(
                        name = "Response with REWRITE_WORD",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.list.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"exercises\": [\n"
                            + "      {\n"
                            + "        \"id\": 1,\n"
                            + "        \"vocabulary_id\": 1,\n"
                            + "        \"question\": \"vui vẻ\",\n"
                            + "        \"question_type\": \"REWRITE_WORD\",\n"
                            + "        \"level\": \"EASY\"\n"
                            + "      }\n"
                            + "    ],\n"
                            + "    \"total_exercises\": 18,\n"
                            + "    \"total_pages\": 2,\n"
                            + "    \"current_page\": 1,\n"
                            + "    \"page_size\": 10\n"
                            + "  }\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "Response with MULTIPLE_CHOICE",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.list.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"exercises\": [\n"
                            + "      {\n"
                            + "        \"id\": 12,\n"
                            + "        \"vocabulary_id\": 12,\n"
                            + "        \"question\": \"vui vẻ\",\n"
                            + "        \"choices\": [\"happy\", \"sad\", \"angry\", \"excited\"],\n"
                            + "        \"question_type\": \"MULTIPLE_CHOICE\",\n"
                            + "        \"level\": \"EASY\"\n"
                            + "      }\n"
                            + "    ],\n"
                            + "    \"total_exercises\": 7,\n"
                            + "    \"total_pages\": 1,\n"
                            + "    \"current_page\": 1,\n"
                            + "    \"page_size\": 10\n"
                            + "  }\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "Response with MATCH_COLUMNS",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.list.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"exercises\": [\n"
                            + "      {\n"
                            + "        \"vocabulary_ids\": [1, 2, 3, 4],\n"
                            + "        \"left_column\": [\"happy\", \"sad\", \"angry\", \"excited\"],\n"
                            + "        \"right_column\": [\"buồn\", \"vui vẻ\", \"hào hứng\", \"tức giận\"],\n"
                            + "        \"right_column_vocabulary_ids\": [2, 1, 4, 3],\n"
                            + "        \"question_type\": \"MATCH_COLUMNS\",\n"
                            + "        \"level\": \"EASY\"\n"
                            + "      }\n"
                            + "    ],\n"
                            + "    \"total_exercises\": 3,\n"
                            + "    \"total_pages\": 1,\n"
                            + "    \"current_page\": 1,\n"
                            + "    \"page_size\": 10\n"
                            + "  }\n"
                            + "}"
                    )
                }
            )
        ),
        @ApiResponse(responseCode = "400", description = "Invalid request data", content = @Content)
    })
    @PostMapping("/list")
    public ResponseEntity<?> listExercises(
        @Valid @RequestBody VocabularyExerciseListRequest request) {

        Map<String, Object> response = new HashMap<>();
        VocabularyExerciseListResponse data = vocabularyExerciseService.listExercises(request);

        response.put("message", VOCABULARY_EXERCISE_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(
        summary = "Submit vocabulary exercise answer",
        description = "Submits an answer using vocabulary_id (REWRITE_WORD, MULTIPLE_CHOICE) or "
            + "vocabulary_ids + right_column_vocabulary_ids (MATCH_COLUMNS).\n\n"
            + "1. **REWRITE_WORD**: vocabulary_id, question_type, user_answer = English word (e.g. \"happy\")\n"
            + "2. **MULTIPLE_CHOICE**: vocabulary_id, question_type, user_answer = chosen English word (e.g. \"happy\")\n"
            + "3. **MATCH_COLUMNS**: vocabulary_ids (4), right_column_vocabulary_ids (4), question_type, "
            + "user_answer = JSON array of 4 right indices for left 0,1,2,3 (e.g. \"[1, 0, 3, 2]\")",
        requestBody = @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Exercise submission data",
            required = true,
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = SubmitVocabularyExerciseRequest.class),
                examples = {
                    @ExampleObject(
                        name = "REWRITE_WORD submission",
                        value = "{\n"
                            + "  \"vocabulary_id\": 1,\n"
                            + "  \"question_type\": \"REWRITE_WORD\",\n"
                            + "  \"user_answer\": \"happy\"\n"
                            + "}",
                        summary = "Submit REWRITE_WORD answer"
                    ),
                    @ExampleObject(
                        name = "MULTIPLE_CHOICE submission",
                        value = "{\n"
                            + "  \"vocabulary_id\": 12,\n"
                            + "  \"question_type\": \"MULTIPLE_CHOICE\",\n"
                            + "  \"user_answer\": \"happy\"\n"
                            + "}",
                        summary = "Submit MULTIPLE_CHOICE answer (chosen English word)"
                    ),
                    @ExampleObject(
                        name = "MATCH_COLUMNS submission",
                        description = "user_answer = array of right indices for left 0,1,2,3.",
                        value = "{\n"
                            + "  \"vocabulary_ids\": [1, 2, 3, 4],\n"
                            + "  \"right_column_vocabulary_ids\": [2, 1, 4, 3],\n"
                            + "  \"question_type\": \"MATCH_COLUMNS\",\n"
                            + "  \"user_answer\": \"[1, 0, 3, 2]\"\n"
                            + "}",
                        summary = "Submit MATCH_COLUMNS answer"
                    )
                }
            )
        )
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Exercise submitted successfully",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = SubmitVocabularyExerciseResponse.class),
                examples = {
                    @ExampleObject(
                        name = "REWRITE_WORD response",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.submit.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"is_correct\": true,\n"
                            + "    \"correct_answer\": \"happy\",\n"
                            + "    \"explanation\": \"Happy có nghĩa là vui vẻ, hạnh phúc trong tiếng Anh.\"\n"
                            + "  }\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "MULTIPLE_CHOICE response",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.submit.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"is_correct\": true,\n"
                            + "    \"correct_answer\": \"happy\",\n"
                            + "    \"explanation\": \"Đáp án đúng là \\\"happy\\\".\"\n"
                            + "  }\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "MATCH_COLUMNS response",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.submit.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"is_correct\": true,\n"
                            + "    \"correct_answer\": \"{\\\"happy\\\": \\\"vui vẻ\\\", "
                            + "\\\"sad\\\": \\\"buồn\\\", ...}\",\n"
                            + "    \"explanation\": \"Nối các từ tiếng Anh với nghĩa tiếng Việt tương ứng.\"\n"
                            + "  }\n"
                            + "}"
                    )
                }
            )
        ),
        @ApiResponse(responseCode = "400", description = "Invalid request data", content = @Content),
        @ApiResponse(responseCode = "404", description = "Vocabulary not found", content = @Content)
    })
    @PostMapping("/submit")
    public ResponseEntity<?> submitExercise(
        @Valid @RequestBody SubmitVocabularyExerciseRequest request) {

        Map<String, Object> response = new HashMap<>();
        SubmitVocabularyExerciseResponse data = vocabularyExerciseService.submitExercise(request);

        response.put("message", VOCABULARY_EXERCISE_SUBMIT_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(
        summary = "Get vocabulary exercise summary",
        description = "Gets summary of vocabulary exercises (total, correct, incorrect) for a specific topic"
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Summary retrieved successfully",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = VocabularyExerciseSummaryResponse.class),
                examples = {
                    @ExampleObject(
                        name = "Summary response",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.summary.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"topic_id\": 1,\n"
                            + "    \"total_exercises\": 18,\n"
                            + "    \"correct_count\": 12,\n"
                            + "    \"incorrect_count\": 3\n"
                            + "  }\n"
                            + "}"
                    )
                }
            )
        )
    })
    @GetMapping("/summary/{topicId}")
    public ResponseEntity<?> getSummary(
        @Parameter(description = "Topic ID", required = true, example = "1")
        @PathVariable Long topicId) {

        Map<String, Object> response = new HashMap<>();
        VocabularyExerciseSummaryResponse data = vocabularyExerciseService.getSummary(topicId);

        response.put("message", VOCABULARY_EXERCISE_SUMMARY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
