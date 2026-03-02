package com.us.aivstep.service;

import com.us.aivstep.dto.admin.CreateGrammarRequest;
import com.us.aivstep.dto.admin.UpdateGrammarRequest;
import com.us.aivstep.dto.common.LearnStatusResponse;
import org.springframework.data.domain.Page;
import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarListRequest;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.entity.Grammar;

public interface GrammarService {
    GrammarDetailResponse getGrammarDetail(Long id);

    LearnStatusResponse markGrammarLearned(Long grammarId);

    GrammarListResponse listGrammars(GrammarListRequest request);

    // Admin CRUD methods
    Grammar createGrammar(CreateGrammarRequest request);

    Grammar updateGrammar(Long id, UpdateGrammarRequest request);

    void deleteGrammar(Long id);

    Page<Grammar> getAllForAdmin(int page, int size);
}