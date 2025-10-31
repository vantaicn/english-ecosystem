package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.GRAMMAR_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.GRAMMAR_LEARN_SUCCESS;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.service.GrammarService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/grammars")
@Tag(name = "Grammar Management", description = "APIs for grammar management")
public class GrammarController {

    private final GrammarService grammarService;

    public GrammarController(GrammarService grammarService) {
        this.grammarService = grammarService;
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
}