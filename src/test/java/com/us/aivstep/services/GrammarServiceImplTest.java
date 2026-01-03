package com.us.aivstep.services;

import static org.instancio.Select.field;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.mockStatic;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.grammar.GrammarDetailResponse;
import com.us.aivstep.dto.grammar.GrammarListRequest;
import com.us.aivstep.dto.grammar.GrammarListResponse;
import com.us.aivstep.entity.Grammar;
import com.us.aivstep.entity.LearnGrammarHistory;
import com.us.aivstep.repository.GrammarRepository;
import com.us.aivstep.repository.LearnGrammarHistoryRepository;
import com.us.aivstep.service.impl.GrammarServiceImpl;
import java.util.Date;
import java.util.List;
import java.util.Optional;
import org.instancio.Instancio;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.server.ResponseStatusException;

public class GrammarServiceImplTest {
    @Mock
    private GrammarRepository grammarRepository;
    @Mock
    private LearnGrammarHistoryRepository learnGrammarHistoryRepository;

    @InjectMocks
    private GrammarServiceImpl grammarService;

    @BeforeEach
    void setup() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testGetGrammarDetail_Success() {
        // Arrange
        Grammar grammar = Instancio.of(Grammar.class)
            .set(field(Grammar::getId), 1L)
            .create();

        when(grammarRepository.findById(1L)).thenReturn(Optional.of(grammar));
        when(learnGrammarHistoryRepository.findByLearnerIdAndGrammarId(anyLong(), eq(1L)))
            .thenReturn(Optional.empty());

        try (var mocked = mockStatic(com.us.aivstep.configs.AuthUtil.class)) {
            mocked.when(com.us.aivstep.configs.AuthUtil::getCurrentUserId).thenReturn(1L);

            // Act
            GrammarDetailResponse result = grammarService.getGrammarDetail(1L);

            // Assert
            assertNotNull(result);
            assertEquals(grammar.getId(), result.getId());
            verify(grammarRepository).findById(1L);
        }
    }

    @Test
    void testGetGrammarDetail_NotFound() {
        when(grammarRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(ResponseStatusException.class,
            () -> grammarService.getGrammarDetail(99L));

        verify(grammarRepository).findById(99L);
    }

    @Test
    void testMarkGrammarLearned_FirstTime() {
        Long userId = 10L;
        Long grammarId = 5L;

        try (var mocked = mockStatic(com.us.aivstep.configs.AuthUtil.class)) {
            mocked.when(com.us.aivstep.configs.AuthUtil::getCurrentUserId)
                .thenReturn(userId);

            LearnGrammarHistory newHistory = LearnGrammarHistory.builder()
                .learnerId(userId)
                .grammarId(grammarId)
                .build();

            when(learnGrammarHistoryRepository.findByLearnerIdAndGrammarId(userId, grammarId))
                .thenReturn(Optional.empty());
            when(learnGrammarHistoryRepository.save(any())).thenAnswer(i -> i.getArgument(0));

            // Act
            LearnStatusResponse result = grammarService.markGrammarLearned(grammarId);

            // Assert
            assertNotNull(result.getLearnedAt());
            verify(learnGrammarHistoryRepository).save(any());
        }
    }

    @Test
    void testMarkGrammarLearned_ReviewExisting() {
        Long userId = 11L;
        Long grammarId = 7L;

        try (var mocked = mockStatic(com.us.aivstep.configs.AuthUtil.class)) {
            mocked.when(com.us.aivstep.configs.AuthUtil::getCurrentUserId)
                .thenReturn(userId);

            LearnGrammarHistory existing = Instancio.of(LearnGrammarHistory.class)
                .set(field(LearnGrammarHistory::getLearnerId), userId)
                .set(field(LearnGrammarHistory::getGrammarId), grammarId)
                .set(field(LearnGrammarHistory::getLearnedAt), new Date())
                .create();

            when(learnGrammarHistoryRepository.findByLearnerIdAndGrammarId(userId, grammarId))
                .thenReturn(Optional.of(existing));
            when(learnGrammarHistoryRepository.save(any())).thenAnswer(i -> i.getArgument(0));

            LearnStatusResponse result = grammarService.markGrammarLearned(grammarId);

            assertNotNull(result.getNextReviewAt());
            verify(learnGrammarHistoryRepository).save(any());
        }
    }

    @Test
    void testListGrammars_AllFilter() {
        Long userId = 1L;

        try (var mocked = mockStatic(com.us.aivstep.configs.AuthUtil.class)) {
            mocked.when(com.us.aivstep.configs.AuthUtil::getCurrentUserId)
                .thenReturn(userId);

            GrammarRepository.GrammarWithLearningInfo grammarInfo =
                mock(GrammarRepository.GrammarWithLearningInfo.class);
            when(grammarInfo.getId()).thenReturn(1L);
            when(grammarInfo.getName()).thenReturn("Passive Voice");
            when(grammarInfo.getContent()).thenReturn("Be + Past Participle");
            when(grammarInfo.getExample()).thenReturn("The cake was eaten.");
            when(grammarInfo.getLabel()).thenReturn("Grammar");

            Page<GrammarRepository.GrammarWithLearningInfo> page =
                new PageImpl<>(List.of(grammarInfo), PageRequest.of(0, 10), 1);

            when(grammarRepository.findGrammarsWithLearningInfo(eq(userId), eq("all"), any()))
                .thenReturn(page);

            GrammarListRequest request = Instancio.of(GrammarListRequest.class)
                .set(field(GrammarListRequest::getFilter), "all")
                .set(field(GrammarListRequest::getPage), 1)
                .set(field(GrammarListRequest::getSize), 10)
                .create();

            GrammarListResponse response = grammarService.listGrammars(request);

            assertEquals(1, response.getGrammars().size());
            assertEquals(1, response.getCurrentPage());
            verify(grammarRepository).findGrammarsWithLearningInfo(anyLong(), eq("all"), any());
        }
    }
}
