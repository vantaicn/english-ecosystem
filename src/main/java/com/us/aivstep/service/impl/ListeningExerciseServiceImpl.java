package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.LISTENING_EXERCISE_NOT_FOUND;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.admin.CreateListeningExerciseRequest;
import com.us.aivstep.dto.admin.UpdateListeningExerciseRequest;
import com.us.aivstep.dto.exercise.ListeningExerciseListItemResponse;
import com.us.aivstep.dto.exercise.ListeningExerciseListRequest;
import com.us.aivstep.dto.exercise.ListeningExerciseListResponse;
import com.us.aivstep.dto.exercise.ListeningExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitListeningExerciseResponse;
import com.us.aivstep.entity.ListeningExercise;
import com.us.aivstep.entity.ListeningExerciseHistory;
import com.us.aivstep.enums.exercise.ListeningExerciseType;
import com.us.aivstep.repository.ListeningExerciseHistoryRepository;
import com.us.aivstep.repository.ListeningExerciseRepository;
import com.us.aivstep.service.ListeningExerciseService;
import java.util.Date;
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
public class ListeningExerciseServiceImpl implements ListeningExerciseService {

    private final ListeningExerciseRepository listeningExerciseRepository;
    private final ListeningExerciseHistoryRepository listeningExerciseHistoryRepository;

    @Autowired
    public ListeningExerciseServiceImpl(
        ListeningExerciseRepository listeningExerciseRepository,
        ListeningExerciseHistoryRepository listeningExerciseHistoryRepository
    ) {
        this.listeningExerciseRepository = listeningExerciseRepository;
        this.listeningExerciseHistoryRepository = listeningExerciseHistoryRepository;
    }

    /**
     * Lists listening exercises with optional question type filter and priority sorting.
     * Priority: 1. Not done yet, 2. Done longest ago, 3. Sort by id for not done.
     *
     * @param request the list request containing topic ID, pagination, and optional question type filter
     * @return the list response with exercises sorted by priority
     */
    @Override
    @Transactional(readOnly = true)
    public ListeningExerciseListResponse listExercises(ListeningExerciseListRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        
        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        Page<ListeningExercise> exercisePage;
        
        // Apply question type filter if provided and not "all"
        if (request.getQuestionType() != null 
            && !request.getQuestionType().trim().isEmpty() 
            && !request.getQuestionType().trim().equalsIgnoreCase("all")) {
            try {
                ListeningExerciseType questionType = ListeningExerciseType.valueOf(
                    request.getQuestionType().trim().toUpperCase());
                exercisePage = listeningExerciseRepository.findByTopicIdAndQuestionTypeWithPriority(
                    request.getTopicId(), questionType, userId, pageable);
            } catch (IllegalArgumentException e) {
                // Invalid question type, fall back to all exercises with priority
                exercisePage = listeningExerciseRepository.findByTopicIdWithPriority(
                    request.getTopicId(), userId, pageable);
            }
        } else {
            // No filter or "all" - get all exercises with priority sorting
            exercisePage = listeningExerciseRepository.findByTopicIdWithPriority(
                request.getTopicId(), userId, pageable);
        }

        // Convert to response DTOs
        List<ListeningExerciseListItemResponse> exerciseList = exercisePage.getContent().stream()
            .map(this::convertToListItemResponse)
            .collect(Collectors.toList());

        ListeningExerciseListResponse response = new ListeningExerciseListResponse();
        response.setExercises(exerciseList);
        response.setTotalExercises((int) exercisePage.getTotalElements());
        response.setTotalPages(exercisePage.getTotalPages());
        response.setCurrentPage(exercisePage.getNumber() + 1); // Convert back to 1-based
        response.setPageSize(exercisePage.getSize());

        return response;
    }

    @Override
    @Transactional
    public SubmitListeningExerciseResponse submitExercise(SubmitListeningExerciseRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Find the exercise
        ListeningExercise exercise = listeningExerciseRepository.findById(request.getListeningExerciseId())
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Listening exercise not found"));

        // Check if answer is correct (case-insensitive comparison with transcript)
        boolean isCorrect = false;
        if (exercise.getTranscript() != null) {
            isCorrect = exercise.getTranscript().trim().equalsIgnoreCase(
                request.getUserAnswer() != null ? request.getUserAnswer().trim() : "");
        }

        // Find existing history or create new
        ListeningExerciseHistory history = listeningExerciseHistoryRepository
            .findByLearnerIdAndListeningExerciseId(userId, request.getListeningExerciseId())
            .orElseGet(() -> ListeningExerciseHistory.builder()
                .learnerId(userId)
                .listeningExerciseId(request.getListeningExerciseId())
                .learnedAt(new Date())
                .build());

        // Update history (overwrite existing record)
        history.setUserAnswer(request.getUserAnswer());
        history.setLearnedAt(new Date());
        listeningExerciseHistoryRepository.save(history);

        // Build response (show answer to user as before; correctness was compared with transcript)
        SubmitListeningExerciseResponse response = new SubmitListeningExerciseResponse();
        response.setIsCorrect(isCorrect);
        response.setCorrectAnswer(exercise.getAnswer());
        response.setTranscript(exercise.getTranscript());

        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public ListeningExerciseSummaryResponse getSummary(Long topicId) {
        Long userId = AuthUtil.getCurrentUserId();

        // Get all exercises for this topic
        List<ListeningExercise> allExercises =
            listeningExerciseRepository.findByTopicId(topicId, Pageable.unpaged()).getContent();
        int totalExercises = allExercises.size();

        // Count correct answers
        Long correctCount = listeningExerciseHistoryRepository
            .countCorrectAnswersByLearnerIdAndTopicId(userId, topicId);

        // Calculate incorrect count
        List<ListeningExerciseHistory> allHistories =
            listeningExerciseHistoryRepository.findByLearnerIdAndTopicId(userId, topicId);
        int incorrectCount = (int) (allHistories.size() - correctCount);

        ListeningExerciseSummaryResponse response = new ListeningExerciseSummaryResponse();
        response.setTopicId(topicId);
        response.setTotalExercises(totalExercises);
        response.setCorrectCount(correctCount.intValue());
        response.setIncorrectCount(incorrectCount);

        return response;
    }

    private ListeningExerciseListItemResponse convertToListItemResponse(ListeningExercise exercise) {
        ListeningExerciseListItemResponse item = new ListeningExerciseListItemResponse();
        item.setId(exercise.getId());
        item.setAudioUrl(exercise.getAudioUrl());
        item.setTranscript(exercise.getTranscript());
        item.setQuestion(exercise.getQuestion());
        item.setQuestionType(exercise.getQuestionType() != null ? exercise.getQuestionType().name() : null);
        item.setLevel(exercise.getLevel() != null ? exercise.getLevel().name() : null);
        return item;
    }

    @Override
    @Transactional
    public ListeningExercise createExercise(CreateListeningExerciseRequest request) {
        ListeningExercise exercise = ListeningExercise.builder()
            .audioUrl(request.getAudioUrl())
            .transcript(request.getTranscript())
            .question(request.getQuestion())
            .answer(request.getAnswer())
            .level(request.getLevel())
            .topicId(request.getTopicId())
            .questionType(request.getQuestionType())
            .build();
        return listeningExerciseRepository.save(exercise);
    }

    @Override
    @Transactional
    public ListeningExercise updateExercise(Long id, UpdateListeningExerciseRequest request) {
        ListeningExercise exercise = listeningExerciseRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, LISTENING_EXERCISE_NOT_FOUND));

        if (request.getAudioUrl() != null) {
            exercise.setAudioUrl(request.getAudioUrl());
        }
        if (request.getTranscript() != null) {
            exercise.setTranscript(request.getTranscript());
        }
        if (request.getQuestion() != null) {
            exercise.setQuestion(request.getQuestion());
        }
        if (request.getAnswer() != null) {
            exercise.setAnswer(request.getAnswer());
        }
        if (request.getLevel() != null) {
            exercise.setLevel(request.getLevel());
        }
        if (request.getTopicId() != null) {
            exercise.setTopicId(request.getTopicId());
        }
        if (request.getQuestionType() != null) {
            exercise.setQuestionType(request.getQuestionType());
        }
        return listeningExerciseRepository.save(exercise);
    }

    @Override
    @Transactional
    public void deleteExercise(Long id) {
        ListeningExercise exercise = listeningExerciseRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, LISTENING_EXERCISE_NOT_FOUND));
        listeningExerciseRepository.delete(exercise);
    }

    @Override
    public org.springframework.data.domain.Page<ListeningExercise> getAllForAdmin(int page, int size) {
        return listeningExerciseRepository.findAll(
            org.springframework.data.domain.PageRequest.of(page - 1, size));
    }
}

