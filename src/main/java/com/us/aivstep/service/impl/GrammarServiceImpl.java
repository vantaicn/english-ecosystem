package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.GRAMMAR_NOT_FOUND;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.admin.CreateGrammarRequest;
import com.us.aivstep.dto.admin.UpdateGrammarRequest;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarListItemResponse;
import com.us.aivstep.dto.grammar.GrammarListRequest;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.entity.Grammar;
import com.us.aivstep.entity.LearnGrammarHistory;
import com.us.aivstep.repository.GrammarRepository;
import com.us.aivstep.repository.LearnGrammarHistoryRepository;
import com.us.aivstep.service.GrammarService;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class GrammarServiceImpl implements GrammarService {

    private final GrammarRepository grammarRepository;
    private final LearnGrammarHistoryRepository learnGrammarHistoryRepository;

    @Autowired
    public GrammarServiceImpl(GrammarRepository grammarRepository,
                              LearnGrammarHistoryRepository learnGrammarHistoryRepository) {
        this.grammarRepository = grammarRepository;
        this.learnGrammarHistoryRepository = learnGrammarHistoryRepository;
    }

    /**
     * Gets grammar detail by ID, including learning history for the current user.
     *
     * @param id the grammar ID
     * @return the grammar detail response
     */
    @Override
    @Transactional(readOnly = true)
    public GrammarDetailResponse getGrammarDetail(Long id) {
        Grammar grammar = grammarRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, GRAMMAR_NOT_FOUND));
        
        Long userId = AuthUtil.getCurrentUserId();
        LearnGrammarHistory history = learnGrammarHistoryRepository
            .findByLearnerIdAndGrammarId(userId, id)
            .orElse(null);
        
        return GrammarDetailResponse.fromEntity(grammar, history);
    }

    @Override
    @Transactional
    public LearnStatusResponse markGrammarLearned(Long grammarId) {
        Long userId = com.us.aivstep.configs.AuthUtil.getCurrentUserId();
        java.util.Date now = new java.util.Date();
        LearnGrammarHistory history = learnGrammarHistoryRepository.findByLearnerIdAndGrammarId(userId, grammarId)
            .orElseGet(() -> LearnGrammarHistory.builder()
                .learnerId(userId)
                .grammarId(grammarId)
                .build());
        if (history.getLearnedAt() == null) {
            history.setLearnedAt(now);
        } else {
            history.setNextReviewAt(now);
        }
        LearnGrammarHistory saved = learnGrammarHistoryRepository.save(history);
        return new LearnStatusResponse(saved.getLearnedAt(), saved.getNextReviewAt());
    }

    @Override
    @Transactional(readOnly = true)
    public GrammarListResponse listGrammars(GrammarListRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        // Validate and normalize filter
        String filter = request.getFilter();
        if (filter == null || (!filter.equals("all") && !filter.equals("learned") && !filter.equals("not_learned"))) {
            filter = "all";
        }

        Page<GrammarRepository.GrammarWithLearningInfo> grammarPage =
            grammarRepository.findGrammarsWithLearningInfo(userId, filter, pageable);

        // Convert to response DTOs
        List<GrammarListItemResponse> grammarList = grammarPage.getContent().stream()
            .map(this::convertToListItemResponse)
            .collect(Collectors.toList());

        GrammarListResponse response = new GrammarListResponse();
        response.setGrammars(grammarList);
        response.setTotalGrammars((int) grammarPage.getTotalElements());
        response.setTotalPages(grammarPage.getTotalPages());
        response.setCurrentPage(grammarPage.getNumber() + 1); // Convert back to 1-based
        response.setPageSize(grammarPage.getSize());

        return response;
    }

    private GrammarListItemResponse convertToListItemResponse(GrammarRepository.GrammarWithLearningInfo info) {
        GrammarListItemResponse item = new GrammarListItemResponse();
        item.setId(info.getId());
        item.setName(info.getName());
        item.setContent(info.getContent());
        item.setExample(info.getExample());
        item.setLabel(info.getLabel());
        item.setLearnedAt(info.getLearnedAt());
        item.setNextReviewAt(info.getNextReviewAt());
        return item;
    }

    @Override
    @Transactional
    public Grammar createGrammar(CreateGrammarRequest request) {
        Grammar grammar = Grammar.builder()
            .name(request.getName())
            .content(request.getContent())
            .example(request.getExample())
            .label(request.getLabel())
            .build();
        return grammarRepository.save(grammar);
    }

    @Override
    @Transactional
    public Grammar updateGrammar(Long id, UpdateGrammarRequest request) {
        Grammar grammar = grammarRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, GRAMMAR_NOT_FOUND));

        if (request.getName() != null) {
            grammar.setName(request.getName());
        }
        if (request.getContent() != null) {
            grammar.setContent(request.getContent());
        }
        if (request.getExample() != null) {
            grammar.setExample(request.getExample());
        }
        if (request.getLabel() != null) {
            grammar.setLabel(request.getLabel());
        }
        return grammarRepository.save(grammar);
    }

    @Override
    @Transactional
    public void deleteGrammar(Long id) {
        Grammar grammar = grammarRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, GRAMMAR_NOT_FOUND));
        grammarRepository.delete(grammar);
    }

    @Override
    public org.springframework.data.domain.Page<Grammar> getAllForAdmin(int page, int size) {
        return grammarRepository.findAll(
            org.springframework.data.domain.PageRequest.of(page - 1, size));
    }
}
