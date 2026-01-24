package com.us.aivstep.service.impl;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.exercise.GrammarExerciseListItemResponse;
import com.us.aivstep.dto.exercise.GrammarExerciseListRequest;
import com.us.aivstep.dto.exercise.GrammarExerciseListResponse;
import com.us.aivstep.dto.exercise.GrammarExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitGrammarExerciseResponse;
import com.us.aivstep.entity.GrammarExercise;
import com.us.aivstep.entity.GrammarExerciseHistory;
import com.us.aivstep.enums.exercise.GrammarExerciseType;
import com.us.aivstep.repository.GrammarExerciseHistoryRepository;
import com.us.aivstep.repository.GrammarExerciseRepository;
import com.us.aivstep.service.GrammarExerciseService;
import java.util.Date;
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
public class GrammarExerciseServiceImpl implements GrammarExerciseService {

    private final GrammarExerciseRepository grammarExerciseRepository;
    private final GrammarExerciseHistoryRepository grammarExerciseHistoryRepository;

    @Autowired
    public GrammarExerciseServiceImpl(
        GrammarExerciseRepository grammarExerciseRepository,
        GrammarExerciseHistoryRepository grammarExerciseHistoryRepository
    ) {
        this.grammarExerciseRepository = grammarExerciseRepository;
        this.grammarExerciseHistoryRepository = grammarExerciseHistoryRepository;
    }

    /**
     * Lists grammar exercises with optional question type filter and priority sorting.
     * Priority: 1. Not done yet, 2. Done longest ago, 3. Sort by id for not done.
     *
     * @param request the list request containing grammar ID, pagination, and optional question type filter
     * @return the list response with exercises sorted by priority
     */
    @Override
    @Transactional(readOnly = true)
    public GrammarExerciseListResponse listExercises(GrammarExerciseListRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        
        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        Page<GrammarExercise> exercisePage;
        
        // Apply question type filter if provided and not "all"
        if (request.getQuestionType() != null 
            && !request.getQuestionType().trim().isEmpty() 
            && !request.getQuestionType().trim().equalsIgnoreCase("all")) {
            try {
                GrammarExerciseType questionType = GrammarExerciseType.valueOf(
                    request.getQuestionType().trim().toUpperCase());
                exercisePage = grammarExerciseRepository.findByGrammarIdAndQuestionTypeWithPriority(
                    request.getGrammarId(), questionType, userId, pageable);
            } catch (IllegalArgumentException e) {
                // Invalid question type, fall back to all exercises with priority
                exercisePage = grammarExerciseRepository.findByGrammarIdWithPriority(
                    request.getGrammarId(), userId, pageable);
            }
        } else {
            // No filter or "all" - get all exercises with priority sorting
            exercisePage = grammarExerciseRepository.findByGrammarIdWithPriority(
                request.getGrammarId(), userId, pageable);
        }

        // Convert to response DTOs
        List<GrammarExerciseListItemResponse> exerciseList = exercisePage.getContent().stream()
            .map(this::convertToListItemResponse)
            .collect(Collectors.toList());

        GrammarExerciseListResponse response = new GrammarExerciseListResponse();
        response.setExercises(exerciseList);
        response.setTotalExercises((int) exercisePage.getTotalElements());
        response.setTotalPages(exercisePage.getTotalPages());
        response.setCurrentPage(exercisePage.getNumber() + 1); // Convert back to 1-based
        response.setPageSize(exercisePage.getSize());

        return response;
    }

    @Override
    @Transactional
    public SubmitGrammarExerciseResponse submitExercise(SubmitGrammarExerciseRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Find the exercise
        GrammarExercise exercise = grammarExerciseRepository.findById(request.getGrammarExerciseId())
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Grammar exercise not found"));

        SubmitGrammarExerciseResponse response = new SubmitGrammarExerciseResponse();

        // Determine correct answer: use extension if not null, otherwise use answer
        String correctAnswer = (exercise.getExtension() != null && !exercise.getExtension().trim().isEmpty())
            ? exercise.getExtension().trim()
            : exercise.getAnswer().trim();
        response.setCorrectAnswer(correctAnswer);

        // Check if answer is correct (case-insensitive comparison)
        boolean isCorrect = correctAnswer.equalsIgnoreCase(request.getUserAnswer().trim());
        response.setIsCorrect(isCorrect);

        // Find existing history or create new
        GrammarExerciseHistory history = grammarExerciseHistoryRepository
            .findByLearnerIdAndGrammarExerciseId(userId, request.getGrammarExerciseId())
            .orElseGet(() -> GrammarExerciseHistory.builder()
                .learnerId(userId)
                .grammarExerciseId(request.getGrammarExerciseId())
                .learnedAt(new Date())
                .build());

        // Update history (overwrite existing record)
        history.setUserAnswer(request.getUserAnswer());
        history.setLearnedAt(new Date());
        grammarExerciseHistoryRepository.save(history);

        // Build response
        response.setExplanation(exercise.getExplanation());

        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public GrammarExerciseSummaryResponse getSummary(Long grammarId) {
        Long userId = AuthUtil.getCurrentUserId();

        // Get all exercises for this grammar
        List<GrammarExercise> allExercises =
            grammarExerciseRepository.findByGrammarId(grammarId, Pageable.unpaged()).getContent();
        int totalExercises = allExercises.size();

        // Get all histories for this grammar
        List<GrammarExerciseHistory> allHistories =
            grammarExerciseHistoryRepository.findByLearnerIdAndGrammarId(userId, grammarId);

        // Create a map of exercise ID to exercise for quick lookup
        Map<Long, GrammarExercise> exerciseMap = allExercises.stream()
            .collect(Collectors.toMap(GrammarExercise::getId, e -> e));

        // Count correct answers (compare with extension if exists, otherwise with answer)
        int correctCount = 0;
        for (GrammarExerciseHistory history : allHistories) {
            GrammarExercise exercise = exerciseMap.get(history.getGrammarExerciseId());
            if (exercise != null) {
                String correctAnswer = (exercise.getExtension() != null && !exercise.getExtension().trim().isEmpty())
                    ? exercise.getExtension().trim()
                    : exercise.getAnswer().trim();

                if (history.getUserAnswer() != null
                    && correctAnswer.equalsIgnoreCase(history.getUserAnswer().trim())) {
                    correctCount++;
                }
            }
        }

        // Calculate incorrect count
        int incorrectCount = allHistories.size() - correctCount;

        GrammarExerciseSummaryResponse response = new GrammarExerciseSummaryResponse();
        response.setGrammarId(grammarId);
        response.setTotalExercises(totalExercises);
        response.setCorrectCount(correctCount);
        response.setIncorrectCount(incorrectCount);

        return response;
    }

    private GrammarExerciseListItemResponse convertToListItemResponse(GrammarExercise exercise) {
        GrammarExerciseListItemResponse item = new GrammarExerciseListItemResponse();
        item.setId(exercise.getId());
        item.setQuestion(exercise.getQuestion());
        item.setExtension(exercise.getExtension());
        item.setQuestionType(exercise.getQuestionType() != null ? exercise.getQuestionType().name() : null);
        item.setLevel(exercise.getLevel() != null ? exercise.getLevel().name() : null);
        return item;
    }
}

