package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.GRAMMAR_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_ENRICH_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_LEARN_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_LIST_SUCCESS;

import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarEnrichRequest;
import com.us.aivstep.dto.grammar.GrammarEnrichResponse;
import com.us.aivstep.repository.FeatureListRepository;
import com.us.aivstep.dto.grammar.GrammarListRequest;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.service.GrammarService;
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
@RequestMapping("/api/v1/grammars")
@Tag(name = "12. Grammar Management", description = "APIs for grammar management")
public class GrammarController {

    private static final String FEATURE_CODE_GRAMMAR_ENRICH = "GRAMMAR_ENRICH";

    private final GrammarService grammarService;
    private final AiServiceClient aiServiceClient;
    private final FeatureListRepository featureListRepository;

    public GrammarController(GrammarService grammarService,
                             AiServiceClient aiServiceClient,
                             FeatureListRepository featureListRepository) {
        this.grammarService = grammarService;
        this.aiServiceClient = aiServiceClient;
        this.featureListRepository = featureListRepository;
    }

    @Operation(summary = "Get grammar detail",
        description = "Retrieves detailed information about a specific grammar")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar detail retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Grammar not found",
            content = @Content)
    })
    @GetMapping("/{id}")
    public ResponseEntity<?> getGrammarDetail(
        @Parameter(description = "Grammar ID", required = true)
        @PathVariable Long id) {

        Map<String, Object> response = new HashMap<>();
        GrammarDetailResponse grammarDetail = grammarService.getGrammarDetail(id);

        response.put("message", GRAMMAR_DETAIL_SUCCESS);
        response.put("data", grammarDetail);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Mark grammar learned or revise",
        description = "If first time, sets learned_at=now; otherwise updates revise_at=now")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar learn status updated",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = LearnStatusResponse.class)))
    })
    @PostMapping("/{id}/learn")
    public ResponseEntity<?> markGrammarLearned(
        @Parameter(description = "Grammar ID", required = true)
        @PathVariable Long id) {
        Map<String, Object> response = new HashMap<>();
        LearnStatusResponse data = grammarService.markGrammarLearned(id);
        response.put("message", GRAMMAR_LEARN_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "List grammars",
        description = "Lists grammars with pagination and filter (all, learned, not_learned). "
            + "Includes learnedAt and reviewAt info.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammars retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarListResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content)
    })
    @PostMapping("/list")
    public ResponseEntity<?> listGrammars(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Grammar list criteria",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarListRequest.class))
        )
        @Valid @RequestBody GrammarListRequest request) {

        Map<String, Object> response = new HashMap<>();
        GrammarListResponse data = grammarService.listGrammars(request);

        response.put("message", GRAMMAR_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Enrich grammar with AI examples",
        description = "Gửi name, content, example của bài ngữ pháp; AI trả về giải thích tóm tắt và 2 ví dụ bổ sung "
            + "(sentence, translation, explanation chi tiết) giúp người học dễ hiểu hơn.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Grammar enrich successful",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarEnrichResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request", content = @Content),
        @ApiResponse(responseCode = "502", description = "AI service error", content = @Content)
    })
    @PostMapping("/enrich")
    public ResponseEntity<?> enrichGrammar(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Grammar lesson: name, content, example",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GrammarEnrichRequest.class)))
        @Valid @RequestBody GrammarEnrichRequest request) {

        GrammarEnrichResponse data = aiServiceClient.enrichGrammar(request);
        featureListRepository.findByCode(FEATURE_CODE_GRAMMAR_ENRICH)
            .ifPresent(f -> data.setTokensUsed(f.getTokenDemand() != null ? f.getTokenDemand() : 0));
        Map<String, Object> response = new HashMap<>();
        response.put("message", GRAMMAR_ENRICH_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}