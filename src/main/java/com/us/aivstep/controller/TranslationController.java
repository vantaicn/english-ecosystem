package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.TRANSLATION_SUCCESS;

import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.dto.ai.TranslationRequest;
import com.us.aivstep.dto.ai.TranslationResponse;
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
@RequestMapping("/api/v1/translation")
@Tag(name = "Translation", description = "Translate vocabulary using AI (context + word → meaning, definition, example, etc.)")
public class TranslationController {

    private final AiServiceClient aiServiceClient;

    public TranslationController(AiServiceClient aiServiceClient) {
        this.aiServiceClient = aiServiceClient;
    }

    @Operation(
        summary = "Translate vocabulary",
        description = "Calls AI service to translate a word in context. Returns meaning, IPA, part of speech, "
            + "definition, example sentence, contextual meaning, word family, tips, level, etc. "
            + "Provider is optional (default from ai-service.default-provider)."
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Translation successful",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = TranslationResponse.class)
            )
        ),
        @ApiResponse(responseCode = "400", description = "Invalid request (missing context or word)", content = @Content),
        @ApiResponse(responseCode = "502", description = "AI service error or unavailable", content = @Content)
    })
    @PostMapping("/translate")
    public ResponseEntity<?> translate(@Valid @RequestBody TranslationRequest request) {
        TranslationResponse data = aiServiceClient.translate(request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", TRANSLATION_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
