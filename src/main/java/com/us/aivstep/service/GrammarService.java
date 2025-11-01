package com.us.aivstep.service;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarListRequest;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;

public interface GrammarService {
    GrammarDetailResponse getGrammarDetail(Long id);

    LearnStatusResponse markGrammarLearned(Long grammarId);
    
    GrammarListResponse listGrammars(GrammarListRequest request);
}