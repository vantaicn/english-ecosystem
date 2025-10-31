package com.us.aivstep.service;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.common.LearnStatusResponse;

public interface GrammarService {
    GrammarDetailResponse getGrammarDetail(Long id);

    LearnStatusResponse markGrammarLearned(Long grammarId);
}