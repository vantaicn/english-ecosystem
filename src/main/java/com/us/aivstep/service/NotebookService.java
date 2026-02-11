package com.us.aivstep.service;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.dto.notebook.AddGrammarToNotebookRequest;
import com.us.aivstep.dto.notebook.AddToNotebookResponse;
import com.us.aivstep.dto.notebook.AddVocabularyToNotebookRequest;
import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;

public interface NotebookService {

    AddToNotebookResponse addVocabularyToNotebook(AddVocabularyToNotebookRequest request);

    AddToNotebookResponse addGrammarToNotebook(AddGrammarToNotebookRequest request);

    VocabularyListResponse getNotebookVocabularies();

    GrammarListResponse getNotebookGrammars();

    VocabularyDetailResponse getNotebookVocabularyDetail(Long vocabularyId);

    GrammarDetailResponse getNotebookGrammarDetail(Long grammarId);

    void removeVocabularyFromNotebook(Long vocabularyId);

    void removeGrammarFromNotebook(Long grammarId);
}
