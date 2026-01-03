package com.us.aivstep.services;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.vocabulary.*;
import com.us.aivstep.entity.*;
import com.us.aivstep.enums.vocabulary.VocabularyLevel;
import com.us.aivstep.repository.*;
import com.us.aivstep.service.impl.VocabularyServiceImpl;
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
class VocabularyServiceImplTest {

    @Mock
    private VocabularyRepository vocabularyRepository;
    @Mock
    private TopicRepository topicRepository;
    @Mock
    private LearnVocabularyHistoryRepository learnVocabularyHistoryRepository;

    @InjectMocks
    private VocabularyServiceImpl vocabularyService;

    private Vocabulary vocab;

    @BeforeEach
    void setup() {
        vocab = new Vocabulary();
        vocab.setId(1L);
        vocab.setWord("apple");
        vocab.setMeaning("a fruit");
        vocab.setLevel(VocabularyLevel.A1);
    }

    // 🧩 1. getVocabularyDetail success
    @Test
    void testGetVocabularyDetail_success() {
        when(vocabularyRepository.findById(1L)).thenReturn(Optional.of(vocab));
        when(learnVocabularyHistoryRepository.findByLearnerIdAndVocabularyId(anyLong(), eq(1L)))
            .thenReturn(Optional.empty());

        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(1L);

            VocabularyDetailResponse result = vocabularyService.getVocabularyDetail(1L);

            assertThat(result).isNotNull();
            assertThat(result.getWord()).isEqualTo("apple");
            verify(vocabularyRepository).findById(1L);
        }
    }

    // 🧩 2. getVocabularyDetail not found
    @Test
    void testGetVocabularyDetail_notFound() {
        when(vocabularyRepository.findById(99L)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> vocabularyService.getVocabularyDetail(99L))
            .isInstanceOf(ResponseStatusException.class);
    }

    // 🧩 3. markVocabularyLearned first time
    @Test
    void testMarkVocabularyLearned_firstTime() {
        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(1L);

            when(learnVocabularyHistoryRepository.findByLearnerIdAndVocabularyId(1L, 1L))
                .thenReturn(Optional.empty());

            LearnVocabularyHistory saved = LearnVocabularyHistory.builder()
                .learnerId(1L).vocabularyId(1L)
                .learnedAt(new Date()).build();
            when(learnVocabularyHistoryRepository.save(any())).thenReturn(saved);

            LearnStatusResponse result = vocabularyService.markVocabularyLearned(1L);

            assertThat(result.getLearnedAt()).isNotNull();
            verify(learnVocabularyHistoryRepository).save(any());
        }
    }

    // 🧩 4. markVocabularyLearned review (already learned)
    @Test
    void testMarkVocabularyLearned_review() {
        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(2L);

            LearnVocabularyHistory existing = LearnVocabularyHistory.builder()
                .learnerId(2L).vocabularyId(1L)
                .learnedAt(new Date()).build();

            when(learnVocabularyHistoryRepository.findByLearnerIdAndVocabularyId(2L, 1L))
                .thenReturn(Optional.of(existing));

            existing.setNextReviewAt(new Date());
            when(learnVocabularyHistoryRepository.save(any())).thenReturn(existing);

            LearnStatusResponse result = vocabularyService.markVocabularyLearned(1L);
            assertThat(result.getNextReviewAt()).isNotNull();
        }
    }

    // 🧩 5. getLevelsSummary()
    @Test
    void testGetLevelsSummary_success() {
        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(10L);

            VocabularyRepository.LevelTopicCount ltc = mock(VocabularyRepository.LevelTopicCount.class);
            when(ltc.getLevel()).thenReturn("A1");
            when(ltc.getTopicId()).thenReturn(100L);
            when(ltc.getWordCount()).thenReturn(5L);

            VocabularyRepository.TopicLearnedCount tlc = mock(VocabularyRepository.TopicLearnedCount.class);
            when(tlc.getTopicId()).thenReturn(100L);
            when(tlc.getLearnedCount()).thenReturn(3L);

            when(vocabularyRepository.countWordsByLevelAndTopic()).thenReturn(List.of(ltc));
            when(learnVocabularyHistoryRepository.countLearnedByTopic(10L)).thenReturn(List.of(tlc));

            Topic topic = new Topic();
            topic.setId(100L);
            topic.setName("Fruits");
            when(topicRepository.findAllById(List.of(100L))).thenReturn(List.of(topic));

            VocabLevelSummaryResponse result = vocabularyService.getLevelsSummary();

            assertThat(result.getLevels()).hasSize(1);
            VocabLevelSummaryResponse.VocabLevelSummary summary = result.getLevels().get(0);
            assertThat(summary.getLevel()).isEqualTo("A1");
            assertThat(summary.getTopics().get(0).getTopicName()).isEqualTo("Fruits");
            assertThat(summary.getCompleted()).isEqualTo(3);
        }
    }

    // 🧩 6. listVocabularies() with filter and pagination
    @Test
    void testListVocabularies_success() {
        try (MockedStatic<AuthUtil> mockedAuth = mockStatic(AuthUtil.class)) {
            mockedAuth.when(AuthUtil::getCurrentUserId).thenReturn(5L);

            VocabularyRepository.VocabularyWithLearningInfo info =
                mock(VocabularyRepository.VocabularyWithLearningInfo.class);
            when(info.getId()).thenReturn(1L);
            when(info.getWord()).thenReturn("apple");
            when(info.getMeaning()).thenReturn("a fruit");
            when(info.getLevel()).thenReturn("A1");

            Page<VocabularyRepository.VocabularyWithLearningInfo> page =
                new PageImpl<>(List.of(info), PageRequest.of(0, 10), 1);

            when(vocabularyRepository.findVocabulariesWithLearningInfo(
                eq(5L), eq(9L), eq(null), eq("all"), any(Pageable.class)))
                .thenReturn(page);

            VocabularyListRequest req = new VocabularyListRequest();
            req.setTopicId(9L);
            req.setPage(1);
            req.setSize(10);
            req.setFilter("all");

            VocabularyListResponse res = vocabularyService.listVocabularies(req);

            assertThat(res.getVocabularies()).hasSize(1);
            assertThat(res.getVocabularies().get(0).getWord()).isEqualTo("apple");
            assertThat(res.getCurrentPage()).isEqualTo(1);
            assertThat(res.getTotalVocabularies()).isEqualTo(1);
        }
    }
}
