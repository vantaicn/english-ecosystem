package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.VOCABULARY_DETAIL_SUCCESS;

import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.service.VocabularyService;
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
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/vocabularies")
@Tag(name = "Vocabulary Management", description = "APIs for vocabulary management")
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
}
