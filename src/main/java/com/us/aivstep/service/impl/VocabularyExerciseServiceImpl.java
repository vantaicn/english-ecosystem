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
import com.us.aivstep.entity.VocabularyExercise;
import com.us.aivstep.entity.VocabularyExerciseHistory;
import com.us.aivstep.enums.exercise.VocabularyExerciseType;
import com.us.aivstep.repository.VocabularyExerciseHistoryRepository;
import com.us.aivstep.repository.VocabularyExerciseRepository;
import com.us.aivstep.service.VocabularyExerciseService;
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
public class VocabularyExerciseServiceImpl implements VocabularyExerciseService {

    private final VocabularyExerciseRepository vocabularyExerciseRepository;
    private final VocabularyExerciseHistoryRepository vocabularyExerciseHistoryRepository;
    private final ObjectMapper objectMapper;

    @Autowired
    public VocabularyExerciseServiceImpl(
        VocabularyExerciseRepository vocabularyExerciseRepository,
        VocabularyExerciseHistoryRepository vocabularyExerciseHistoryRepository
    ) {
        this.vocabularyExerciseRepository = vocabularyExerciseRepository;
        this.vocabularyExerciseHistoryRepository = vocabularyExerciseHistoryRepository;
        this.objectMapper = new ObjectMapper();
    }

    /**
     * Lists vocabulary exercises with optional question type filter and priority sorting.
     * Priority: 1. Not done yet, 2. Done longest ago, 3. Sort by id for not done.
     *
     * @param request the list request containing topic ID, pagination, and optional question type filter
     * @return the list response with exercises sorted by priority
     */
    @Override
    @Transactional(readOnly = true)
    public VocabularyExerciseListResponse listExercises(VocabularyExerciseListRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        Page<VocabularyExercise> exercisePage;

        // Apply question type filter if provided and not "all"
        if (request.getQuestionType() != null
            && !request.getQuestionType().trim().isEmpty()
            && !request.getQuestionType().trim().equalsIgnoreCase("all")) {
            try {
                VocabularyExerciseType questionType = VocabularyExerciseType.valueOf(
                    request.getQuestionType().trim().toUpperCase());
                exercisePage = vocabularyExerciseRepository.findByTopicIdAndQuestionTypeWithPriority(
                    request.getTopicId(), questionType, userId, pageable);
            } catch (IllegalArgumentException e) {
                // Invalid question type, fall back to all exercises with priority
                exercisePage = vocabularyExerciseRepository.findByTopicIdWithPriority(
                    request.getTopicId(), userId, pageable);
            }
        } else {
            // No filter or "all" - get all exercises with priority sorting
            exercisePage = vocabularyExerciseRepository.findByTopicIdWithPriority(
                request.getTopicId(), userId, pageable);
        }

        // Convert to response DTOs
        List<VocabularyExerciseListItemResponse> exerciseList = exercisePage.getContent().stream()
            .map(this::convertToListItemResponse)
            .collect(Collectors.toList());

        VocabularyExerciseListResponse response = new VocabularyExerciseListResponse();
        response.setExercises(exerciseList);
        response.setTotalExercises((int) exercisePage.getTotalElements());
        response.setTotalPages(exercisePage.getTotalPages());
        response.setCurrentPage(exercisePage.getNumber() + 1); // Convert back to 1-based
        response.setPageSize(exercisePage.getSize());

        return response;
    }

    /**
     * Submits a vocabulary exercise answer and checks correctness.
     * Handles different answer formats based on question_type:
     * - REWRITE_WORD: Simple string comparison (case-insensitive)
     * - MULTIPLE_CHOICE: Compare A/B/C/D
     * - MATCH_COLUMNS: Compare JSON objects (order-independent)
     *
     * @param request the submit request with exercise ID and user answer
     * @return response with correctness, correct answer, and explanation
     */
    @Override
    @Transactional
    public SubmitVocabularyExerciseResponse submitExercise(SubmitVocabularyExerciseRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Find the exercise
        VocabularyExercise exercise = vocabularyExerciseRepository.findById(request.getVocabularyExerciseId())
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Vocabulary exercise not found"));

        SubmitVocabularyExerciseResponse response = new SubmitVocabularyExerciseResponse();
        response.setCorrectAnswer(exercise.getAnswer());
        response.setExplanation(exercise.getExplanation());

        // Check if answer is correct based on question type
        boolean isCorrect = checkAnswer(exercise, request.getUserAnswer());
        response.setIsCorrect(isCorrect);

        // Find existing history or create new
        VocabularyExerciseHistory history = vocabularyExerciseHistoryRepository
            .findByLearnerIdAndVocabularyExerciseId(userId, request.getVocabularyExerciseId())
            .orElseGet(() -> VocabularyExerciseHistory.builder()
                .learnerId(userId)
                .vocabularyExerciseId(request.getVocabularyExerciseId())
                .learnedAt(new Date())
                .build());

        // Update history (overwrite existing record)
        history.setUserAnswer(request.getUserAnswer());
        history.setLearnedAt(new Date());
        vocabularyExerciseHistoryRepository.save(history);

        return response;
    }

    /**
     * Gets summary of vocabulary exercises for a specific topic.
     *
     * @param topicId the topic ID
     * @return summary with total, correct, and incorrect counts
     */
    @Override
    @Transactional(readOnly = true)
    public VocabularyExerciseSummaryResponse getSummary(Long topicId) {
        Long userId = AuthUtil.getCurrentUserId();

        // Get all exercises for this topic
        List<VocabularyExercise> allExercises =
            vocabularyExerciseRepository.findByTopicId(topicId, Pageable.unpaged()).getContent();
        int totalExercises = allExercises.size();

        // Count correct answers
        Long correctCount = vocabularyExerciseHistoryRepository
            .countCorrectAnswersByLearnerIdAndTopicId(userId, topicId);

        // Calculate incorrect count
        List<VocabularyExerciseHistory> allHistories =
            vocabularyExerciseHistoryRepository.findByLearnerIdAndTopicId(userId, topicId);
        int incorrectCount = (int) (allHistories.size() - correctCount);

        VocabularyExerciseSummaryResponse response = new VocabularyExerciseSummaryResponse();
        response.setTopicId(topicId);
        response.setTotalExercises(totalExercises);
        response.setCorrectCount(correctCount.intValue());
        response.setIncorrectCount(incorrectCount);

        return response;
    }

    /**
     * Converts VocabularyExercise entity to VocabularyExerciseListItemResponse DTO.
     * Parses JSON strings for MATCH_COLUMNS and MULTIPLE_CHOICE.
     *
     * @param exercise the exercise entity
     * @return the list item response DTO
     */
    private VocabularyExerciseListItemResponse convertToListItemResponse(VocabularyExercise exercise) {
        VocabularyExerciseListItemResponse item = new VocabularyExerciseListItemResponse();
        item.setId(exercise.getId());
        item.setQuestionType(exercise.getQuestionType() != null ? exercise.getQuestionType().name() : null);
        item.setLevel(exercise.getLevel() != null ? exercise.getLevel().name() : null);

        // Parse question and options based on question type
        if (exercise.getQuestionType() == VocabularyExerciseType.MATCH_COLUMNS) {
            // For MATCH_COLUMNS, question is a JSON array of left column words
            try {
                List<String> questionList = objectMapper.readValue(
                    exercise.getQuestion(), new TypeReference<List<String>>() {
                    });
                item.setQuestion(questionList);
            } catch (Exception e) {
                // Fallback to string if parsing fails
                item.setQuestion(exercise.getQuestion());
            }
        } else {
            // For REWRITE_WORD and MULTIPLE_CHOICE, question is a string
            item.setQuestion(exercise.getQuestion());
        }

        // Parse options if exists
        if (exercise.getOptions() != null && !exercise.getOptions().trim().isEmpty()) {
            try {
                List<String> optionsList = objectMapper.readValue(
                    exercise.getOptions(), new TypeReference<List<String>>() {
                    });
                item.setOptions(optionsList);
            } catch (Exception e) {
                // If parsing fails, set null
                item.setOptions(null);
            }
        } else {
            item.setOptions(null);
        }

        return item;
    }

    /**
     * Checks if user answer is correct based on question type.
     *
     * @param exercise   the exercise
     * @param userAnswer the user's answer
     * @return true if correct, false otherwise
     */
    private boolean checkAnswer(VocabularyExercise exercise, String userAnswer) {
        if (userAnswer == null || userAnswer.trim().isEmpty()) {
            return false;
        }

        VocabularyExerciseType questionType = exercise.getQuestionType();
        String correctAnswer = exercise.getAnswer();

        if (questionType == VocabularyExerciseType.REWRITE_WORD) {
            // Simple case-insensitive string comparison
            return correctAnswer.trim().equalsIgnoreCase(userAnswer.trim());
        } else if (questionType == VocabularyExerciseType.MULTIPLE_CHOICE) {
            // Compare A/B/C/D (case-insensitive)
            return correctAnswer.trim().equalsIgnoreCase(userAnswer.trim());
        } else if (questionType == VocabularyExerciseType.MATCH_COLUMNS) {
            // Compare JSON objects (order-independent)
            try {
                Map<String, String> correctMap = objectMapper.readValue(
                    correctAnswer, new TypeReference<Map<String, String>>() {
                    });
                Map<String, String> userMap = objectMapper.readValue(
                    userAnswer, new TypeReference<Map<String, String>>() {
                    });

                // Compare maps (order-independent)
                return correctMap.equals(userMap);
            } catch (Exception e) {
                // If JSON parsing fails, fallback to string comparison
                return correctAnswer.trim().equalsIgnoreCase(userAnswer.trim());
            }
        }

        return false;
    }
}
