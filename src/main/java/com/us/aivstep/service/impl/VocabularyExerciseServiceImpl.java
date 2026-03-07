package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.exercise.SubmitVocabularyExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitVocabularyExerciseResponse;
import com.us.aivstep.dto.exercise.VocabularyExerciseListItemResponse;
import com.us.aivstep.dto.exercise.VocabularyExerciseListRequest;
import com.us.aivstep.dto.exercise.VocabularyExerciseListResponse;
import com.us.aivstep.dto.exercise.VocabularyExerciseSummaryResponse;
import com.us.aivstep.entity.LearnVocabularyHistory;
import com.us.aivstep.entity.NotebookEntry;
import com.us.aivstep.entity.Vocabulary;
import com.us.aivstep.enums.exercise.VocabularyExerciseType;
import com.us.aivstep.enums.notebook.NotebookType;
import com.us.aivstep.repository.LearnVocabularyHistoryRepository;
import com.us.aivstep.repository.NotebookEntryRepository;
import com.us.aivstep.repository.NotebookRepository;
import com.us.aivstep.repository.VocabularyRepository;
import com.us.aivstep.service.VocabularyExerciseService;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class VocabularyExerciseServiceImpl implements VocabularyExerciseService {

    private static final int MATCH_COLUMNS_GROUP_SIZE = 4;
    private static final int MULTIPLE_CHOICE_CHOICES_SIZE = 4;

    private final VocabularyRepository vocabularyRepository;
    private final LearnVocabularyHistoryRepository learnVocabularyHistoryRepository;
    private final NotebookRepository notebookRepository;
    private final NotebookEntryRepository notebookEntryRepository;
    private final ObjectMapper objectMapper = new ObjectMapper();

    public VocabularyExerciseServiceImpl(
        VocabularyRepository vocabularyRepository,
        LearnVocabularyHistoryRepository learnVocabularyHistoryRepository,
        NotebookRepository notebookRepository,
        NotebookEntryRepository notebookEntryRepository
    ) {
        this.vocabularyRepository = vocabularyRepository;
        this.learnVocabularyHistoryRepository = learnVocabularyHistoryRepository;
        this.notebookRepository = notebookRepository;
        this.notebookEntryRepository = notebookEntryRepository;
    }

    /**
     * Returns vocabulary IDs that are in the current user's vocabulary notebook (to exclude from exercises).
     */
    private List<Long> getNotebookVocabularyIds(Long userId) {
        return notebookRepository.findByOwnerIdAndType(userId, NotebookType.VOCABULARY)
            .map(notebook -> notebookEntryRepository.findByNotebookIdAndVocabularyIdIsNotNullOrderByCreatedAtDesc(notebook.getId()))
            .orElse(Collections.emptyList())
            .stream()
            .map(NotebookEntry::getVocabularyId)
            .filter(id -> id != null)
            .distinct()
            .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public VocabularyExerciseListResponse listExercises(VocabularyExerciseListRequest request) {
        Long learnerId = AuthUtil.getCurrentUserId();
        List<Long> topicIds = request.getTopicIds();
        if (topicIds == null || topicIds.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "At least one topic_id is required");
        }
        int page = Math.max(1, request.getPage());
        int size = Math.max(1, request.getSize());
        int zeroBasedPage = page - 1;

        List<Long> excludeIds = getNotebookVocabularyIds(learnerId);
        boolean excludeEmpty = excludeIds.isEmpty();

        VocabularyExerciseType questionType = parseQuestionType(request.getQuestionType());
        List<VocabularyExerciseListItemResponse> exercises = new ArrayList<>();
        long totalExercises;
        int totalPages;

        if (questionType == VocabularyExerciseType.MATCH_COLUMNS) {
            int vocabPageSize = size * MATCH_COLUMNS_GROUP_SIZE;
            Page<Vocabulary> vocabPage = vocabularyRepository.findRandomByTopicIdInExcludingIds(
                topicIds, excludeIds, excludeEmpty, PageRequest.of(zeroBasedPage, vocabPageSize));

            long totalVocab = vocabPage.getTotalElements();
            totalExercises = (totalVocab + MATCH_COLUMNS_GROUP_SIZE - 1) / MATCH_COLUMNS_GROUP_SIZE;
            totalPages = totalExercises == 0 ? 0 : (int) ((totalExercises + size - 1) / size);

            List<Vocabulary> vocabs = vocabPage.getContent();
            for (int g = 0; g < vocabs.size() / MATCH_COLUMNS_GROUP_SIZE; g++) {
                int from = g * MATCH_COLUMNS_GROUP_SIZE;
                int to = from + MATCH_COLUMNS_GROUP_SIZE;
                if (to > vocabs.size()) break;
                List<Vocabulary> group = vocabs.subList(from, to);
                exercises.add(buildMatchColumnsItem(group));
            }
        } else {
            Page<Vocabulary> vocabPage = vocabularyRepository.findRandomByTopicIdInExcludingIds(
                topicIds, excludeIds, excludeEmpty, PageRequest.of(zeroBasedPage, size));
            List<Vocabulary> vocabs = vocabPage.getContent();
            totalExercises = vocabPage.getTotalElements();
            totalPages = vocabPage.getTotalPages();

            boolean isMultipleChoice = (questionType == VocabularyExerciseType.MULTIPLE_CHOICE);
            for (Vocabulary v : vocabs) {
                if (isMultipleChoice) {
                    exercises.add(buildMultipleChoiceItem(v));
                } else {
                    exercises.add(buildRewriteWordItem(v));
                }
            }
        }

        VocabularyExerciseListResponse response = new VocabularyExerciseListResponse();
        response.setExercises(exercises);
        response.setTotalExercises((int) totalExercises);
        response.setTotalPages(totalPages);
        response.setCurrentPage(page);
        response.setPageSize(size);
        return response;
    }

    private VocabularyExerciseListItemResponse buildRewriteWordItem(Vocabulary v) {
        VocabularyExerciseListItemResponse item = new VocabularyExerciseListItemResponse();
        item.setId(v.getId());
        item.setVocabularyId(v.getId());
        item.setQuestion(v.getMeaning());
        item.setQuestionType(VocabularyExerciseType.REWRITE_WORD.name());
        item.setLevel(v.getLevel() != null ? v.getLevel().name() : null);
        return item;
    }

    private VocabularyExerciseListItemResponse buildMultipleChoiceItem(Vocabulary v) {
        VocabularyExerciseListItemResponse item = new VocabularyExerciseListItemResponse();
        item.setId(v.getId());
        item.setVocabularyId(v.getId());
        item.setQuestion(v.getMeaning());
        item.setQuestionType(VocabularyExerciseType.MULTIPLE_CHOICE.name());
        item.setLevel(v.getLevel() != null ? v.getLevel().name() : null);

        Page<Vocabulary> others = vocabularyRepository.findRandomByTopicIdExcludingId(
            v.getTopicId(), v.getId(), PageRequest.of(0, MULTIPLE_CHOICE_CHOICES_SIZE - 1));
        List<String> choices = new ArrayList<>();
        choices.add(v.getWord());
        others.getContent().forEach(o -> choices.add(o.getWord()));
        Collections.shuffle(choices);
        item.setChoices(choices);
        return item;
    }

    private VocabularyExerciseListItemResponse buildMatchColumnsItem(List<Vocabulary> group) {
        VocabularyExerciseListItemResponse item = new VocabularyExerciseListItemResponse();
        item.setVocabularyIds(group.stream().map(Vocabulary::getId).collect(Collectors.toList()));
        item.setLeftColumn(group.stream().map(Vocabulary::getWord).collect(Collectors.toList()));
        List<String> meanings = group.stream().map(Vocabulary::getMeaning).collect(Collectors.toList());
        List<Long> ids = group.stream().map(Vocabulary::getId).collect(Collectors.toList());
        List<Integer> indices = new ArrayList<>();
        for (int i = 0; i < ids.size(); i++) indices.add(i);
        Collections.shuffle(indices);
        List<String> rightColumn = new ArrayList<>();
        List<Long> rightIds = new ArrayList<>();
        for (int i : indices) {
            rightColumn.add(meanings.get(i));
            rightIds.add(ids.get(i));
        }
        item.setRightColumn(rightColumn);
        item.setRightColumnVocabularyIds(rightIds);
        item.setQuestionType(VocabularyExerciseType.MATCH_COLUMNS.name());
        item.setLevel(group.get(0).getLevel() != null ? group.get(0).getLevel().name() : null);
        return item;
    }

    @Override
    @Transactional
    public SubmitVocabularyExerciseResponse submitExercise(SubmitVocabularyExerciseRequest request) {
        String qt = request.getQuestionType();
        if (qt == null || qt.isBlank()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "question_type is required");
        }
        VocabularyExerciseType questionType;
        try {
            questionType = VocabularyExerciseType.valueOf(qt.trim().toUpperCase());
        } catch (IllegalArgumentException e) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid question_type");
        }

        SubmitVocabularyExerciseResponse response = new SubmitVocabularyExerciseResponse();

        if (questionType == VocabularyExerciseType.MATCH_COLUMNS) {
            List<Long> vocabularyIds = request.getVocabularyIds();
            List<Long> rightColumnVocabularyIds = request.getRightColumnVocabularyIds();
            if (vocabularyIds == null || vocabularyIds.size() != MATCH_COLUMNS_GROUP_SIZE
                || rightColumnVocabularyIds == null || rightColumnVocabularyIds.size() != MATCH_COLUMNS_GROUP_SIZE) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "vocabulary_ids and right_column_vocabulary_ids must have 4 elements");
            }
            List<Integer> userIndices;
            try {
                userIndices = objectMapper.readValue(request.getUserAnswer(),
                    new TypeReference<List<Integer>>() {});
            } catch (Exception e) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "user_answer must be JSON array of 4 integers");
            }
            if (userIndices.size() != MATCH_COLUMNS_GROUP_SIZE) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "user_answer must have 4 indices");
            }
            boolean correct = true;
            for (int i = 0; i < MATCH_COLUMNS_GROUP_SIZE; i++) {
                int rightIdx = userIndices.get(i);
                if (rightIdx < 0 || rightIdx >= MATCH_COLUMNS_GROUP_SIZE
                    || !rightColumnVocabularyIds.get(rightIdx).equals(vocabularyIds.get(i))) {
                    correct = false;
                    break;
                }
            }
            response.setIsCorrect(correct);
            Map<String, String> correctMap = new HashMap<>();
            for (int i = 0; i < vocabularyIds.size(); i++) {
                Vocabulary v = vocabularyRepository.findById(vocabularyIds.get(i)).orElse(null);
                if (v != null) correctMap.put(v.getWord(), v.getMeaning());
            }
            try {
                response.setCorrectAnswer(objectMapper.writeValueAsString(correctMap));
            } catch (Exception e) {
                response.setCorrectAnswer(correctMap.toString());
            }
            response.setExplanation("Nối các từ tiếng Anh với nghĩa tiếng Việt tương ứng.");
            if (correct) {
                Long learnerId = AuthUtil.getCurrentUserId();
                Date now = new Date();
                for (Long vocabId : vocabularyIds) {
                    upsertLearnHistory(learnerId, vocabId, now);
                }
            }
            return response;
        }

        Long vocabularyId = request.getVocabularyId();
        if (vocabularyId == null || vocabularyId < 1) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "vocabulary_id is required for this question_type");
        }
        Vocabulary vocabulary = vocabularyRepository.findById(vocabularyId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Vocabulary not found"));

        String userAnswer = request.getUserAnswer();
        if (userAnswer == null) userAnswer = "";

        boolean isCorrect;
        if (questionType == VocabularyExerciseType.REWRITE_WORD) {
            isCorrect = vocabulary.getWord().trim().equalsIgnoreCase(userAnswer.trim());
            response.setCorrectAnswer(vocabulary.getWord());
            response.setExplanation("Từ tiếng Anh của \"" + vocabulary.getMeaning() + "\" là \"" + vocabulary.getWord() + "\".");
        } else {
            isCorrect = vocabulary.getWord().trim().equalsIgnoreCase(userAnswer.trim());
            response.setCorrectAnswer(vocabulary.getWord());
            response.setExplanation("Đáp án đúng là \"" + vocabulary.getWord() + "\".");
        }
        response.setIsCorrect(isCorrect);

        if (isCorrect) {
            upsertLearnHistory(AuthUtil.getCurrentUserId(), vocabularyId, new Date());
        }
        return response;
    }

    private void upsertLearnHistory(Long learnerId, Long vocabularyId, Date learnedAt) {
        LearnVocabularyHistory h = learnVocabularyHistoryRepository
            .findByLearnerIdAndVocabularyId(learnerId, vocabularyId)
            .orElseGet(() -> LearnVocabularyHistory.builder()
                .learnerId(learnerId)
                .vocabularyId(vocabularyId)
                .learnedAt(learnedAt)
                .build());
        h.setLearnedAt(learnedAt);
        learnVocabularyHistoryRepository.save(h);
    }

    @Override
    @Transactional(readOnly = true)
    public VocabularyExerciseSummaryResponse getSummary(Long topicId) {
        Long learnerId = AuthUtil.getCurrentUserId();
        long total = vocabularyRepository.countByTopicId(topicId);
        long learnedCount = learnVocabularyHistoryRepository.countDistinctByLearnerIdAndTopicId(learnerId, topicId);

        VocabularyExerciseSummaryResponse response = new VocabularyExerciseSummaryResponse();
        response.setTopicId(topicId);
        response.setTotalExercises((int) total);
        response.setCorrectCount((int) learnedCount);
        response.setIncorrectCount(0);
        return response;
    }

    private VocabularyExerciseType parseQuestionType(String questionType) {
        if (questionType == null || questionType.trim().isEmpty() || questionType.trim().equalsIgnoreCase("all")) {
            return VocabularyExerciseType.REWRITE_WORD;
        }
        try {
            return VocabularyExerciseType.valueOf(questionType.trim().toUpperCase());
        } catch (IllegalArgumentException e) {
            return VocabularyExerciseType.REWRITE_WORD;
        }
    }
}
