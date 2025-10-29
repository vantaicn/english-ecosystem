package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.GRAMMAR_NOT_FOUND;

import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.entity.Grammar;
import com.us.aivstep.repository.GrammarRepository;
import com.us.aivstep.service.GrammarService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class GrammarServiceImpl implements GrammarService {

    private final GrammarRepository grammarRepository;

    @Autowired
    public GrammarServiceImpl(GrammarRepository grammarRepository) {
        this.grammarRepository = grammarRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public GrammarDetailResponse getGrammarDetail(Long id) {
        Grammar grammar = grammarRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, GRAMMAR_NOT_FOUND));
        return GrammarDetailResponse.fromEntity(grammar);
    }
}