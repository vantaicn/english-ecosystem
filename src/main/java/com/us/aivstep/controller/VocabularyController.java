package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.VOCABULARY_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.VOCABULARY_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.VOCAB_LEARN_SUCCESS;
import static com.us.aivstep.constant.Message.VOCAB_LEVELS_SUMMARY_SUCCESS;

import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.vocabulary.VocabLevelSummaryResponse;
import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListRequest;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;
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
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/vocabularies")
@Tag(name = "11. Vocabulary Management", description = "APIs for vocabulary management")
public class VocabularyController {

    private final VocabularyService vocabularyService;

    public VocabularyController(VocabularyService vocabularyService) {
        this.vocabularyService = vocabularyService;
    }

    @Operation(summary = "Get vocabulary detail",
        description = "Retrieves detailed information about a specific vocabulary")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabulary detail retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = VocabularyDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Vocabulary not found",
            content = @Content)
    })
    @GetMapping("/{id}")
    public ResponseEntity<?> getVocabularyDetail(
        @Parameter(description = "Vocabulary ID", required = true)
        @PathVariable Long id) {

        Map<String, Object> response = new HashMap<>();
        VocabularyDetailResponse vocabularyDetail = vocabularyService.getVocabularyDetail(id);

        response.put("message", VOCABULARY_DETAIL_SUCCESS);
        response.put("data", vocabularyDetail);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get vocabulary levels summary",
        description = "Returns levels, topic count per level, topics with word and learned counts")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabulary levels summary retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = VocabLevelSummaryResponse.class)))
    })
    @GetMapping("/levels/summary")
    public ResponseEntity<?> getVocabularyLevelsSummary() {
        Map<String, Object> response = new HashMap<>();
        VocabLevelSummaryResponse data = vocabularyService.getLevelsSummary();
        response.put("message", VOCAB_LEVELS_SUMMARY_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Mark vocabulary learned or revise",
        description = "If first time, sets learned_at=now; otherwise updates revise_at=now")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabulary learn status updated",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = LearnStatusResponse.class)))
    })
    @org.springframework.web.bind.annotation.PostMapping("/{id}/learn")
    public ResponseEntity<?> markVocabularyLearned(
        @Parameter(description = "Vocabulary ID", required = true)
        @PathVariable Long id) {
        Map<String, Object> response = new HashMap<>();
        LearnStatusResponse data = vocabularyService.markVocabularyLearned(id);
        response.put("message", VOCAB_LEARN_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "List all learned vocabularies",
        description = "Lists all vocabularies the current user has learned. "
            + "Use learned_today=true to only return vocabularies learned today.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Learned vocabularies retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = VocabularyListResponse.class)))
    })
    @GetMapping("/learned")
    public ResponseEntity<?> listLearnedVocabularies(
        @Parameter(description = "If true, only return vocabularies learned today", example = "false")
        @RequestParam(name = "learned_today", required = false, defaultValue = "false") Boolean learnedToday) {

        Map<String, Object> response = new HashMap<>();
        VocabularyListResponse data = vocabularyService.listLearnedVocabularies(Boolean.TRUE.equals(learnedToday));
        response.put("message", VOCABULARY_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "List vocabularies by topic",
        description = "Lists vocabularies by topic_id with pagination and filter (all, learned, not_learned). "
            + "Includes learnedAt and reviewAt info.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Vocabularies retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = VocabularyListResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content)
    })
    @PostMapping("/list")
    public ResponseEntity<?> listVocabularies(
        @Parameter(description = "Topic ID", required = true)
        @RequestBody @Valid VocabularyListRequest request) {

        Map<String, Object> response = new HashMap<>();
        VocabularyListResponse data = vocabularyService.listVocabularies(request);

        response.put("message", VOCABULARY_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
