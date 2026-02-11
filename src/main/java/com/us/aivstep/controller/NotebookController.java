package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.NOTEBOOK_ADD_SUCCESS;
import static com.us.aivstep.constant.Message.NOTEBOOK_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.NOTEBOOK_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.NOTEBOOK_REMOVE_SUCCESS;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.dto.notebook.AddGrammarToNotebookRequest;
import com.us.aivstep.dto.notebook.AddToNotebookResponse;
import com.us.aivstep.dto.notebook.AddVocabularyToNotebookRequest;
import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;
import com.us.aivstep.service.NotebookService;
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
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/notebook")
@Tag(name = "Notebook (Sổ tay)", description = "APIs for personal notebook: add/list/detail/remove vocabulary and grammar")
public class NotebookController {

    private final NotebookService notebookService;

    public NotebookController(NotebookService notebookService) {
        this.notebookService = notebookService;
    }

    @Operation(summary = "Add vocabulary to notebook",
        description = "Add existing vocabulary by vocabulary_id, or create new vocabulary and add. "
            + "Check duplicate: only one entry per vocabulary in user's notebook.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Added successfully",
            content = @Content(schema = @Schema(implementation = AddToNotebookResponse.class))),
        @ApiResponse(responseCode = "400", description = "Already in notebook or invalid payload", content = @Content),
        @ApiResponse(responseCode = "404", description = "Vocabulary not found", content = @Content)
    })
    @PostMapping("/vocabularies")
    public ResponseEntity<?> addVocabulary(@Valid @RequestBody AddVocabularyToNotebookRequest request) {
        AddToNotebookResponse data = notebookService.addVocabularyToNotebook(request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_ADD_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Add grammar to notebook",
        description = "Add existing grammar by grammar_id, or create new grammar and add. "
            + "Check duplicate: only one entry per grammar in user's notebook.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Added successfully",
            content = @Content(schema = @Schema(implementation = AddToNotebookResponse.class))),
        @ApiResponse(responseCode = "400", description = "Already in notebook or invalid payload", content = @Content),
        @ApiResponse(responseCode = "404", description = "Grammar not found", content = @Content)
    })
    @PostMapping("/grammars")
    public ResponseEntity<?> addGrammar(@Valid @RequestBody AddGrammarToNotebookRequest request) {
        AddToNotebookResponse data = notebookService.addGrammarToNotebook(request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_ADD_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get notebook vocabulary list",
        description = "Returns list of vocabularies in user's notebook. Same structure as vocabulary list API.")
    @ApiResponse(responseCode = "200", description = "OK",
        content = @Content(schema = @Schema(implementation = VocabularyListResponse.class)))
    @GetMapping("/vocabularies")
    public ResponseEntity<?> getNotebookVocabularies() {
        VocabularyListResponse data = notebookService.getNotebookVocabularies();
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get notebook grammar list",
        description = "Returns list of grammars in user's notebook. Same structure as grammar list API.")
    @ApiResponse(responseCode = "200", description = "OK",
        content = @Content(schema = @Schema(implementation = GrammarListResponse.class)))
    @GetMapping("/grammars")
    public ResponseEntity<?> getNotebookGrammars() {
        GrammarListResponse data = notebookService.getNotebookGrammars();
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_LIST_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get notebook vocabulary detail",
        description = "Detail of a vocabulary in notebook. Same as vocabulary detail (with learned_at from notebook entry).")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "OK",
            content = @Content(schema = @Schema(implementation = VocabularyDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Not in notebook or vocabulary not found", content = @Content)
    })
    @GetMapping("/vocabularies/{vocabularyId}")
    public ResponseEntity<?> getNotebookVocabularyDetail(
        @Parameter(required = true) @PathVariable Long vocabularyId) {
        VocabularyDetailResponse data = notebookService.getNotebookVocabularyDetail(vocabularyId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_DETAIL_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Get notebook grammar detail",
        description = "Detail of a grammar in notebook. Same as grammar detail (with learned_at from notebook entry).")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "OK",
            content = @Content(schema = @Schema(implementation = GrammarDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Not in notebook or grammar not found", content = @Content)
    })
    @GetMapping("/grammars/{grammarId}")
    public ResponseEntity<?> getNotebookGrammarDetail(
        @Parameter(required = true) @PathVariable Long grammarId) {
        GrammarDetailResponse data = notebookService.getNotebookGrammarDetail(grammarId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_DETAIL_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Remove vocabulary from notebook",
        description = "Removes the vocabulary entry from user's notebook. Does not delete the vocabulary from system.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Removed successfully"),
        @ApiResponse(responseCode = "404", description = "Vocabulary not in notebook", content = @Content)
    })
    @DeleteMapping("/vocabularies/{vocabularyId}")
    public ResponseEntity<?> removeVocabularyFromNotebook(
        @Parameter(required = true) @PathVariable Long vocabularyId) {
        notebookService.removeVocabularyFromNotebook(vocabularyId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_REMOVE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }

    @Operation(summary = "Remove grammar from notebook",
        description = "Removes the grammar entry from user's notebook. Does not delete the grammar from system.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Removed successfully"),
        @ApiResponse(responseCode = "404", description = "Grammar not in notebook", content = @Content)
    })
    @DeleteMapping("/grammars/{grammarId}")
    public ResponseEntity<?> removeGrammarFromNotebook(
        @Parameter(required = true) @PathVariable Long grammarId) {
        notebookService.removeGrammarFromNotebook(grammarId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", NOTEBOOK_REMOVE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
