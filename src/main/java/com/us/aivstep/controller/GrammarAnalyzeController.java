package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.GRAMMAR_ANALYZE_SUCCESS;

import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.dto.ai.GrammarAnalyzeRequest;
import com.us.aivstep.dto.ai.GrammarAnalyzeResponse;
import com.us.aivstep.repository.FeatureListRepository;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/grammar")
@Tag(name = "Grammar Analyze", description = "Analyze grammar of highlighted text in passage context via AI service (provider/temperature from config)")
public class GrammarAnalyzeController {

    private static final String FEATURE_CODE_GRAMMAR_ANALYZE = "GRAMMAR_ANALYZE";

    private final AiServiceClient aiServiceClient;
    private final FeatureListRepository featureListRepository;

    public GrammarAnalyzeController(AiServiceClient aiServiceClient,
                                    FeatureListRepository featureListRepository) {
        this.aiServiceClient = aiServiceClient;
        this.featureListRepository = featureListRepository;
    }

    @Operation(
        summary = "Analyze grammar",
        description = "Calls AI service to analyze grammar of highlighted text within full passage context. "
            + "Returns contextual meaning and list of grammar points (name, short_info, content, example, usage_context, additional_examples). "
            + "Provider and temperature are read from application config, not from request."
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Grammar analysis successful",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = GrammarAnalyzeResponse.class)
            )
        ),
        @ApiResponse(responseCode = "400", description = "Invalid request (missing highlighted_text or full_passage_context)", content = @Content),
        @ApiResponse(responseCode = "502", description = "AI service error or unavailable", content = @Content)
    })
    @PostMapping("/analyze")
    public ResponseEntity<?> analyze(@Valid @RequestBody GrammarAnalyzeRequest request) {
        GrammarAnalyzeResponse data = aiServiceClient.analyzeGrammar(request);
        featureListRepository.findByCode(FEATURE_CODE_GRAMMAR_ANALYZE)
            .ifPresent(f -> data.setTokensUsed(f.getTokenDemand() != null ? f.getTokenDemand() : 0));
        Map<String, Object> response = new HashMap<>();
        response.put("message", GRAMMAR_ANALYZE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
