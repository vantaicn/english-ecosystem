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
@Tag(name = "Vocabulary Exercise Management",
    description = "APIs for vocabulary exercise management with 3 types: REWRITE_WORD, MATCH_COLUMNS, MULTIPLE_CHOICE")
public class VocabularyExerciseController {

    private final VocabularyExerciseService vocabularyExerciseService;

    public VocabularyExerciseController(VocabularyExerciseService vocabularyExerciseService) {
        this.vocabularyExerciseService = vocabularyExerciseService;
    }

    @Operation(
        summary = "List vocabulary exercises",
        description = "Lists vocabulary exercises by topic ID with pagination and priority sorting. "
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
                        name = "List all types",
                        value = "{\n"
                            + "  \"topic_id\": 1,\n"
                            + "  \"question_type\": \"all\",\n"
                            + "  \"page\": 1,\n"
                            + "  \"size\": 10\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "Filter by REWRITE_WORD",
                        value = "{\n"
                            + "  \"topic_id\": 1,\n"
                            + "  \"question_type\": \"REWRITE_WORD\",\n"
                            + "  \"page\": 1,\n"
                            + "  \"size\": 10\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "Filter by MULTIPLE_CHOICE",
                        value = "{\n"
                            + "  \"topic_id\": 1,\n"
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
                            + "        \"question\": \"Từ tiếng Anh của 'vui vẻ' là gì?\",\n"
                            + "        \"options\": null,\n"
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
                            + "        \"question\": \"What is the meaning of 'happy' in Vietnamese?\",\n"
                            + "        \"options\": [\"vui vẻ\", \"buồn\", \"tức giận\", \"sợ hãi\"],\n"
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
                            + "        \"id\": 9,\n"
                            + "        \"question\": [\"happy\", \"sad\", \"angry\", \"excited\"],\n"
                            + "        \"options\": [\"vui vẻ\", \"buồn\", \"tức giận\", \"hào hứng\", \"sợ hãi\"],\n"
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
        description = "Submits an answer for a vocabulary exercise and returns correctness. "
            + "The format of user_answer depends on question_type:\n\n"
            + "1. **REWRITE_WORD**: Simple English word (e.g., \"happy\")\n"
            + "2. **MULTIPLE_CHOICE**: Single letter A, B, C, or D (e.g., \"A\")\n"
            +
            "3. **MATCH_COLUMNS**: JSON string with mappings "
            +
            "(e.g., \"{\\\"happy\\\": \\\"vui vẻ\\\", \\\"sad\\\": \\\"buồn\\\"}\")\n\n"
            + "**IMPORTANT for MATCH_COLUMNS**:\n"
            + "- user_answer must be a **JSON string** (escaped), not a JSON object\n"
            + "- Format: Map each English word to its Vietnamese meaning\n"
            + "- Example request body:\n"
            + "```json\n"
            + "{\n"
            + "  \"vocabulary_exercise_id\": 9,\n"
            +
            "  \"user_answer\": \"{\\\"happy\\\": \\\"vui vẻ\\\", "
            +
            "\\\"sad\\\": \\\"buồn\\\", \\\"angry\\\": \\\"tức giận\\\", \\\"excited\\\": \\\"hào hứng\\\"}\"\n"
            + "}\n"
            + "```\n"
            + "- Note: The entire mapping must be a string, with escaped quotes inside",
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
                            + "  \"vocabulary_exercise_id\": 1,\n"
                            + "  \"user_answer\": \"happy\"\n"
                            + "}",
                        summary = "Submit REWRITE_WORD answer"
                    ),
                    @ExampleObject(
                        name = "MULTIPLE_CHOICE submission",
                        value = "{\n"
                            + "  \"vocabulary_exercise_id\": 12,\n"
                            + "  \"user_answer\": \"A\"\n"
                            + "}",
                        summary = "Submit MULTIPLE_CHOICE answer"
                    ),
                    @ExampleObject(
                        name = "MATCH_COLUMNS submission",
                        description = "For MATCH_COLUMNS, user_answer is a JSON string (not object). "
                            + "Map each English word from the question array to its Vietnamese meaning from options.",
                        value = "{\n"
                            + "  \"vocabulary_exercise_id\": 9,\n"
                            +
                            "  \"user_answer\": \"{\\\"happy\\\": \\\"vui vẻ\\\", \\\"sad\\\": \\\"buồn\\\", "
                            +
                            "\\\"angry\\\": \\\"tức giận\\\", \\\"excited\\\": \\\"hào hứng\\\"}\"\n"
                            + "}",
                        summary = "Submit MATCH_COLUMNS answer (JSON string)"
                    ),
                    @ExampleObject(
                        name = "MATCH_COLUMNS submission - Alternative format",
                        description = "If using a JSON library, you can stringify the object first. "
                            + "The final user_answer in the request must still be a string.",
                        value = "{\n"
                            + "  \"vocabulary_exercise_id\": 10,\n"
                            +
                            "  \"user_answer\": \"{\\\"school\\\": \\\"trường học\\\", \\\"teacher\\\": "
                            +
                            "\\\"giáo viên\\\", \\\"student\\\": \\\"học sinh\\\", \\\"book\\\": \\\"sách\\\"}\"\n"
                            + "}",
                        summary = "MATCH_COLUMNS with different words"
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
                            + "    \"correct_answer\": \"A\",\n"
                            + "    \"explanation\": \"Happy có nghĩa là vui vẻ trong tiếng Việt.\"\n"
                            + "  }\n"
                            + "}"
                    ),
                    @ExampleObject(
                        name = "MATCH_COLUMNS response",
                        value = "{\n"
                            + "  \"message\": \"vocabulary.exercise.submit.success\",\n"
                            + "  \"data\": {\n"
                            + "    \"is_correct\": true,\n"
                            +
                            "    \"correct_answer\": \"{\\\"happy\\\": \\\"vui vẻ\\\", "
                            +
                            "\\\"sad\\\": \\\"buồn\\\", \\\"angry\\\": \\\"tức giận\\\", "
                            +
                            "\\\"excited\\\": \\\"hào hứng\\\"}\",\n"
                            + "    \"explanation\": \"Nối các từ tiếng Anh với nghĩa tiếng Việt tương ứng.\"\n"
                            + "  }\n"
                            + "}"
                    )
                }
            )
        ),
        @ApiResponse(responseCode = "400", description = "Invalid request data", content = @Content),
        @ApiResponse(responseCode = "404", description = "Vocabulary exercise not found", content = @Content)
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
