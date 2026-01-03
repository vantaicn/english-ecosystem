package com.us.aivstep.services;

import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.pronunciation.PronunciationDetailResponse;
import com.us.aivstep.dto.pronunciation.PronunciationListRequest;
import com.us.aivstep.dto.pronunciation.PronunciationListResponse;
import com.us.aivstep.entity.LearnPronunciationHistory;
import com.us.aivstep.entity.Pronunciation;
import com.us.aivstep.repository.LearnPronunciationHistoryRepository;
import com.us.aivstep.repository.PronunciationRepository;
import com.us.aivstep.repository.PronunciationRepository.PronunciationWithLearningInfo;
import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.service.impl.PronunciationServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.*;
import org.springframework.data.domain.*;
import org.springframework.web.server.ResponseStatusException;

import java.util.*;

import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(org.mockito.junit.jupiter.MockitoExtension.class)
class PronunciationServiceImplTest {

    @Mock
    private PronunciationRepository pronunciationRepository;

    @Mock
    private LearnPronunciationHistoryRepository learnPronunciationHistoryRepository;

    @InjectMocks
    private PronunciationServiceImpl pronunciationService;

    private Pronunciation pronunciation;

    @BeforeEach
    void setUp() {
        pronunciation = new Pronunciation();
        pronunciation.setId(1L);
        pronunciation.setIpa("/aɪ/");
        pronunciation.setExplanation("Sample explanation");
    }

    // 🧩 1. Test getPronunciationDetail success
    @Test
    void testGetPronunciationDetail_success() {
        when(pronunciationRepository.findById(1L)).thenReturn(Optional.of(pronunciation));
        when(learnPronunciationHistoryRepository.findByLearnerIdAndPronunciationId(anyLong(), eq(1L)))
            .thenReturn(Optional.empty());

        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(1L);

            PronunciationDetailResponse result = pronunciationService.getPronunciationDetail(1L);

            assertThat(result).isNotNull();
            assertThat(result.getIpa()).isEqualTo("/aɪ/");
            verify(pronunciationRepository, times(1)).findById(1L);
        }
    }

    // 🧩 2. Test getPronunciationDetail not found
    @Test
    void testGetPronunciationDetail_notFound() {
        when(pronunciationRepository.findById(99L)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> pronunciationService.getPronunciationDetail(99L))
            .isInstanceOf(ResponseStatusException.class);
    }

    // 🧩 3. Test markPronunciationLearned (first time)
    @Test
    void testMarkPronunciationLearned_firstTime() {
        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) { // ✅ bọc trong try
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(1L);

            when(learnPronunciationHistoryRepository.findByLearnerIdAndPronunciationId(1L, 1L))
                .thenReturn(Optional.empty());

            LearnPronunciationHistory saved = LearnPronunciationHistory.builder()
                .learnerId(1L)
                .pronunciationId(1L)
                .learnedAt(new Date())
                .build();
            when(learnPronunciationHistoryRepository.save(any())).thenReturn(saved);

            LearnStatusResponse result = pronunciationService.markPronunciationLearned(1L);

            assertThat(result.getLearnedAt()).isNotNull();
            verify(learnPronunciationHistoryRepository).save(any());
        }
    }

    // 🧩 4. Test markPronunciationLearned (already learned → review)
    @Test
    void testMarkPronunciationLearned_review() {
        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(1L);

            LearnPronunciationHistory existing = LearnPronunciationHistory.builder()
                .learnerId(1L)
                .pronunciationId(1L)
                .learnedAt(new Date())
                .build();

            when(learnPronunciationHistoryRepository.findByLearnerIdAndPronunciationId(1L, 1L))
                .thenReturn(Optional.of(existing));

            LearnPronunciationHistory saved = existing;
            saved.setNextReviewAt(new Date());

            when(learnPronunciationHistoryRepository.save(any())).thenReturn(saved);

            LearnStatusResponse result = pronunciationService.markPronunciationLearned(1L);

            assertThat(result.getNextReviewAt()).isNotNull();
        }
    }

    // 🧩 5. Test listPronunciations()
    @Test
    void testListPronunciations_success() {
        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(1L);

            PronunciationWithLearningInfo mockInfo = mock(PronunciationWithLearningInfo.class);
            when(mockInfo.getId()).thenReturn(1L);
            when(mockInfo.getIpa()).thenReturn("/æ/");
            when(mockInfo.getExplanation()).thenReturn("Explanation");

            Page<PronunciationWithLearningInfo> mockPage = new PageImpl<>(
                List.of(mockInfo),
                PageRequest.of(0, 10),
                1
            );

            when(pronunciationRepository.findPronunciationsWithLearningInfo(eq(1L), eq("all"), any()))
                .thenReturn(mockPage);

            PronunciationListRequest request = new PronunciationListRequest();
            request.setPage(1);
            request.setSize(10);
            request.setFilter("all");

            PronunciationListResponse result = pronunciationService.listPronunciations(request);

            assertThat(result.getPronunciations()).hasSize(1);
            assertThat(result.getTotalPronunciations()).isEqualTo(1);
            assertThat(result.getCurrentPage()).isEqualTo(1);
        }
    }
}
