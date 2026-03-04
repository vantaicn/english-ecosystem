package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.VOCABULARY_NOT_FOUND;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.admin.CreateVocabularyRequest;
import com.us.aivstep.dto.admin.UpdateVocabularyRequest;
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
import com.us.aivstep.enums.forum.TopicType;
import com.us.aivstep.repository.LearnVocabularyHistoryRepository;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.repository.VocabularyRepository;
import com.us.aivstep.service.VocabularyService;
import java.util.ArrayList;
import java.util.Calendar;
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

    @Override
    @Transactional(readOnly = true)
    public VocabularyListResponse listLearnedVocabularies(boolean learnedTodayOnly) {
        Long userId = AuthUtil.getCurrentUserId();
        List<LearnVocabularyHistoryRepository.VocabIdWithLearnedAt> learned;

        if (learnedTodayOnly) {
            Calendar cal = Calendar.getInstance();
            cal.set(Calendar.HOUR_OF_DAY, 0);
            cal.set(Calendar.MINUTE, 0);
            cal.set(Calendar.SECOND, 0);
            cal.set(Calendar.MILLISECOND, 0);
            Date startOfDay = cal.getTime();
            cal.add(Calendar.DAY_OF_MONTH, 1);
            Date endOfDay = cal.getTime();
            learned = learnVocabularyHistoryRepository.findLearnedTodayVocabularyIdsWithLatestLearnedAt(
                userId, startOfDay, endOfDay);
        } else {
            learned = learnVocabularyHistoryRepository.findLearnedVocabularyIdsWithLatestLearnedAt(userId);
        }

        List<Long> vocabIds = learned.stream()
            .map(LearnVocabularyHistoryRepository.VocabIdWithLearnedAt::getVocabularyId)
            .collect(Collectors.toList());
        if (vocabIds.isEmpty()) {
            VocabularyListResponse response = new VocabularyListResponse();
            response.setVocabularies(new ArrayList<>());
            response.setTotalVocabularies(0);
            response.setTotalPages(0);
            response.setCurrentPage(1);
            response.setPageSize(0);
            return response;
        }

        Map<Long, Date> vocabIdToLearnedAt = learned.stream()
            .collect(Collectors.toMap(LearnVocabularyHistoryRepository.VocabIdWithLearnedAt::getVocabularyId,
                LearnVocabularyHistoryRepository.VocabIdWithLearnedAt::getLearnedAt, (a, b) -> a));
        List<Vocabulary> vocabularies = vocabularyRepository.findAllById(vocabIds);
        Map<Long, Vocabulary> vocabMap = vocabularies.stream().collect(Collectors.toMap(Vocabulary::getId, v -> v));
        List<VocabularyListItemResponse> items = new ArrayList<>();
        for (LearnVocabularyHistoryRepository.VocabIdWithLearnedAt entry : learned) {
            Vocabulary v = vocabMap.get(entry.getVocabularyId());
            if (v == null) continue;
            VocabularyListItemResponse item = toListItemResponse(v, entry.getLearnedAt());
            items.add(item);
        }

        VocabularyListResponse response = new VocabularyListResponse();
        response.setVocabularies(items);
        response.setTotalVocabularies(items.size());
        response.setTotalPages(1);
        response.setCurrentPage(1);
        response.setPageSize(items.size());
        return response;
    }

    private VocabularyListItemResponse toListItemResponse(Vocabulary v, Date learnedAt) {
        VocabularyListItemResponse item = new VocabularyListItemResponse();
        item.setId(v.getId());
        item.setPartOfSpeech(v.getPartOfSpeech());
        item.setIpa(v.getIpa());
        item.setWord(v.getWord());
        item.setMeaning(v.getMeaning());
        item.setDefinition(v.getDefinition());
        item.setExample(v.getExample());
        item.setLevel(v.getLevel() != null ? v.getLevel().name() : null);
        item.setLabel(v.getLabel() != null ? v.getLabel().name() : null);
        item.setTopicId(v.getTopicId());
        item.setLearnedAt(learnedAt);
        item.setNextReviewAt(null);
        return item;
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

    @Override
    @Transactional
    public Vocabulary createVocabulary(CreateVocabularyRequest request) {
        Vocabulary vocabulary = Vocabulary.builder()
            .topicId(request.getTopicId())
            .partOfSpeech(request.getPartOfSpeech())
            .ipa(request.getIpa())
            .word(request.getWord())
            .meaning(request.getMeaning())
            .definition(request.getDefinition())
            .example(request.getExample())
            .level(request.getLevel())
            .label(request.getLabel())
            .build();
        return vocabularyRepository.save(vocabulary);
    }

    @Override
    @Transactional
    public Vocabulary updateVocabulary(Long id, UpdateVocabularyRequest request) {
        Vocabulary vocabulary = vocabularyRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, VOCABULARY_NOT_FOUND));

        if (request.getTopicId() != null) {
            vocabulary.setTopicId(request.getTopicId());
        }
        if (request.getPartOfSpeech() != null) {
            vocabulary.setPartOfSpeech(request.getPartOfSpeech());
        }
        if (request.getIpa() != null) {
            vocabulary.setIpa(request.getIpa());
        }
        if (request.getWord() != null) {
            vocabulary.setWord(request.getWord());
        }
        if (request.getMeaning() != null) {
            vocabulary.setMeaning(request.getMeaning());
        }
        if (request.getDefinition() != null) {
            vocabulary.setDefinition(request.getDefinition());
        }
        if (request.getExample() != null) {
            vocabulary.setExample(request.getExample());
        }
        if (request.getLevel() != null) {
            vocabulary.setLevel(request.getLevel());
        }
        if (request.getLabel() != null) {
            vocabulary.setLabel(request.getLabel());
        }
        return vocabularyRepository.save(vocabulary);
    }

    @Override
    @Transactional
    public void deleteVocabulary(Long id) {
        Vocabulary vocabulary = vocabularyRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, VOCABULARY_NOT_FOUND));
        vocabularyRepository.delete(vocabulary);
    }

    @Override
    public org.springframework.data.domain.Page<Vocabulary> getAllForAdmin(int page, int size) {
        return vocabularyRepository.findAll(
            org.springframework.data.domain.PageRequest.of(page - 1, size));
    }

    @Override
    @Transactional(readOnly = true)
    public List<Topic> getVocabularyTopics() {
        return topicRepository.findByType(TopicType.VOCABULARY);
    }
}
