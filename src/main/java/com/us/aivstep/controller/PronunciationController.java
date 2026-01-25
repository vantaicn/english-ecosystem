package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.PRONUNCIATION_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_LEARN_SUCCESS;
import static com.us.aivstep.constant.Message.PRONUNCIATION_LIST_SUCCESS;

import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.dto.pronunciation.PronunciationListRequest;
import com.us.aivstep.dto.pronunciation.PronunciationListResponse;
import com.us.aivstep.service.PronunciationService;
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
@RequestMapping("/api/v1/pronunciations")
@Tag(name = "13. Pronunciation Management", description = "APIs for pronunciation management")
public class PronunciationController {

    private final PronunciationService pronunciationService;

    public PronunciationController(PronunciationService pronunciationService) {
        this.pronunciationService = pronunciationService;
    }

    @Operation(summary = "Get pronunciation detail",
        description = "Retrieves detailed information about a specific pronunciation")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation detail retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Pronunciation not found",
            content = @Content)
    })
    @GetMapping("/{id}")
    public ResponseEntity<?> getPronunciationDetail(
        @Parameter(description = "Pronunciation ID", required = true)
        @PathVariable Long id) {

        Map<String, Object> response = new HashMap<>();
        PronunciationDetailResponse pronunciationDetail = pronunciationService.getPronunciationDetail(id);

        response.put("message", PRONUNCIATION_DETAIL_SUCCESS);
        response.put("data", pronunciationDetail);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Mark pronunciation learned or revise",
        description = "If first time, sets learned_at=now; otherwise updates revise_at=now")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciation learn status updated",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = LearnStatusResponse.class)))
    })
    @PostMapping("/{id}/learn")
    public ResponseEntity<?> markPronunciationLearned(
        @Parameter(description = "Pronunciation ID", required = true)
        @PathVariable Long id) {
        Map<String, Object> response = new HashMap<>();
        LearnStatusResponse data = pronunciationService.markPronunciationLearned(id);
        response.put("message", PRONUNCIATION_LEARN_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "List pronunciations",
        description = "Lists pronunciations with pagination and filter (all, learned, not_learned). "
            + "Includes learnedAt and reviewAt info.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Pronunciations retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationListResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content)
    })
    @PostMapping("/list")
    public ResponseEntity<?> listPronunciations(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Pronunciation list criteria",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PronunciationListRequest.class))
        )
        @Valid @RequestBody PronunciationListRequest request) {

        Map<String, Object> response = new HashMap<>();
        PronunciationListResponse data = pronunciationService.listPronunciations(request);

        response.put("message", PRONUNCIATION_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
