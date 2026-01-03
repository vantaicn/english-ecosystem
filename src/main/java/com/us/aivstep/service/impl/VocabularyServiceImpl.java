package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.VOCABULARY_NOT_FOUND;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.common.LearnStatusResponse;
import com.us.aivstep.dto.vocabulary.VocabLevelSummaryResponse;
import com.us.aivstep.dto.vocabulary.VocabLevelSummaryResponse.VocabTopicSummary;
import com.us.aivstep.dto.vocabulary.VocabularyDetailResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListItemResponse;
import com.us.aivstep.dto.vocabulary.VocabularyListRequest;
import com.us.aivstep.dto.vocabulary.VocabularyListResponse;
import com.us.aivstep.entity.LearnVocabularyHistory;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.entity.Vocabulary;
import com.us.aivstep.repository.LearnVocabularyHistoryRepository;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.repository.VocabularyRepository;
import com.us.aivstep.service.VocabularyService;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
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
public class VocabularyServiceImpl implements VocabularyService {

    private final VocabularyRepository vocabularyRepository;
    private final TopicRepository topicRepository;
    private final LearnVocabularyHistoryRepository learnVocabularyHistoryRepository;

    @Autowired
    public VocabularyServiceImpl(VocabularyRepository vocabularyRepository, TopicRepository topicRepository,
                                 LearnVocabularyHistoryRepository learnVocabularyHistoryRepository) {
        this.vocabularyRepository = vocabularyRepository;
        this.topicRepository = topicRepository;
        this.learnVocabularyHistoryRepository = learnVocabularyHistoryRepository;
    }

    /**
     * Gets vocabulary detail by ID, including learning history for the current user.
     *
     * @param id the vocabulary ID
     * @return the vocabulary detail response
     */
    @Override
    @Transactional(readOnly = true)
    public VocabularyDetailResponse getVocabularyDetail(Long id) {
        Vocabulary vocabulary = vocabularyRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, VOCABULARY_NOT_FOUND));
        
        Long userId = AuthUtil.getCurrentUserId();
        LearnVocabularyHistory history = learnVocabularyHistoryRepository
            .findByLearnerIdAndVocabularyId(userId, id)
            .orElse(null);
        
        return VocabularyDetailResponse.fromEntity(vocabulary, history);
    }

    @Transactional(readOnly = true)
    public VocabLevelSummaryResponse getLevelsSummary() {
        Long userId = AuthUtil.getCurrentUserId();

        List<VocabularyRepository.LevelTopicCount> wordCounts = vocabularyRepository.countWordsByLevelAndTopic();
        List<VocabularyRepository.TopicLearnedCount> learnedCounts =
            learnVocabularyHistoryRepository.countLearnedByTopic(userId);

        Map<Long, Long> topicIdToLearned = learnedCounts.stream()
            .collect(Collectors.toMap(VocabularyRepository.TopicLearnedCount::getTopicId,
                VocabularyRepository.TopicLearnedCount::getLearnedCount));

        // Collect all topicIds to load names
        List<Long> topicIds = wordCounts.stream().map(VocabularyRepository.LevelTopicCount::getTopicId).distinct()
            .collect(Collectors.toList());
        Map<Long, String> topicIdToName = new HashMap<>();
        if (!topicIds.isEmpty()) {
            List<Topic> topics = topicRepository.findAllById(topicIds);
            for (Topic t : topics) {
                topicIdToName.put(t.getId(), t.getName());
            }
        }

        // Group by level
        Map<String, List<VocabularyRepository.LevelTopicCount>> byLevel = wordCounts.stream()
            .collect(Collectors.groupingBy(VocabularyRepository.LevelTopicCount::getLevel));

        List<VocabLevelSummaryResponse.VocabLevelSummary> levelSummaries = new ArrayList<>();
        for (Map.Entry<String, List<VocabularyRepository.LevelTopicCount>> entry : byLevel.entrySet()) {
            String level = entry.getKey();
            List<VocabularyRepository.LevelTopicCount> perTopic = entry.getValue();

            List<VocabLevelSummaryResponse.VocabTopicSummary> topicSummaries = perTopic.stream()
                .map(row -> {
                    VocabLevelSummaryResponse.VocabTopicSummary v = new VocabLevelSummaryResponse.VocabTopicSummary();
                    v.setTopicId(row.getTopicId());
                    v.setTopicName(topicIdToName.get(row.getTopicId()));
                    v.setWordCount(row.getWordCount());
                    v.setLearnedCount(topicIdToLearned.getOrDefault(row.getTopicId(), 0L));
                    return v;
                }).sorted(Comparator.comparing(VocabTopicSummary::getTopicName,
                    Comparator.nullsLast(String::compareToIgnoreCase)))
                .collect(Collectors.toList());

            VocabLevelSummaryResponse.VocabLevelSummary lvl = new VocabLevelSummaryResponse.VocabLevelSummary();
            lvl.setLevel(level);
            lvl.setTopicCount(topicSummaries.size());
            // completed = total learned words across this level
            int totalLearned = topicSummaries.stream()
                .mapToInt(ts -> ts.getLearnedCount() == null ? 0 : ts.getLearnedCount().intValue()).sum();
            lvl.setCompleted(totalLearned);
            lvl.setTopics(topicSummaries);
            levelSummaries.add(lvl);
        }

        // Sort levels by common order A1..C2 if possible
        List<String> order = List.of("A1", "A2", "B1", "B2", "C1", "C2");
        levelSummaries.sort(Comparator.comparingInt(ls -> {
            int idx = order.indexOf(ls.getLevel());
            return idx >= 0 ? idx : Integer.MAX_VALUE;
        }));

        VocabLevelSummaryResponse response = new VocabLevelSummaryResponse();
        response.setLevels(levelSummaries);
        return response;
    }

    @Transactional
    public LearnStatusResponse markVocabularyLearned(Long vocabId) {
        Long userId = AuthUtil.getCurrentUserId();
        Date now = new Date();
        LearnVocabularyHistory history =
            learnVocabularyHistoryRepository.findByLearnerIdAndVocabularyId(userId, vocabId)
                .orElseGet(() -> LearnVocabularyHistory.builder()
                    .learnerId(userId)
                    .vocabularyId(vocabId)
                    .build());

        if (history.getLearnedAt() == null) {
            history.setLearnedAt(now);
        } else {
            history.setNextReviewAt(now);
        }
        LearnVocabularyHistory saved = learnVocabularyHistoryRepository.save(history);
        return new LearnStatusResponse(saved.getLearnedAt(), saved.getNextReviewAt());
    }

    @Override
    @Transactional(readOnly = true)
    public VocabularyListResponse listVocabularies(VocabularyListRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        // Validate and normalize filter
        String filter = request.getFilter();
        if (filter == null || (!filter.equals("all") && !filter.equals("learned") && !filter.equals("not_learned"))) {
            filter = "all";
        }

        // Level is optional, can be null
        String level = request.getLevel();

        Page<VocabularyRepository.VocabularyWithLearningInfo> vocabPage =
            vocabularyRepository.findVocabulariesWithLearningInfo(
                userId,
                request.getTopicId(),
                level,
                filter,
                pageable
            );

        // Convert to response DTOs
        List<VocabularyListItemResponse> vocabList = vocabPage.getContent().stream()
            .map(this::convertToListItemResponse)
            .collect(Collectors.toList());

        VocabularyListResponse response = new VocabularyListResponse();
        response.setVocabularies(vocabList);
        response.setTotalVocabularies((int) vocabPage.getTotalElements());
        response.setTotalPages(vocabPage.getTotalPages());
        response.setCurrentPage(vocabPage.getNumber() + 1); // Convert back to 1-based
        response.setPageSize(vocabPage.getSize());

        return response;
    }

    private VocabularyListItemResponse convertToListItemResponse(VocabularyRepository.VocabularyWithLearningInfo info) {
        VocabularyListItemResponse item = new VocabularyListItemResponse();
        item.setId(info.getId());
        item.setPartOfSpeech(info.getPartOfSpeech());
        item.setIpa(info.getIpa());
        item.setWord(info.getWord());
        item.setMeaning(info.getMeaning());
        item.setDefinition(info.getDefinition());
        item.setExample(info.getExample());
        item.setLevel(info.getLevel());
        item.setLabel(info.getLabel());
        item.setTopicId(info.getTopicId());
        item.setLearnedAt(info.getLearnedAt());
        item.setNextReviewAt(info.getNextReviewAt());
        return item;
    }
}
