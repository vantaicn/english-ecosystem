package com.us.aivstep.service;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;

public interface GrammarService {
    GrammarDetailResponse getGrammarDetail(Long id);
}