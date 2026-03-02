package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.PRONUNCIATION_EXERCISE_NOT_FOUND;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.admin.CreatePronunciationExerciseRequest;
import com.us.aivstep.dto.admin.UpdatePronunciationExerciseRequest;
import com.us.aivstep.dto.exercise.PronunciationExerciseListItemResponse;
import com.us.aivstep.dto.exercise.PronunciationExerciseListRequest;
import com.us.aivstep.dto.exercise.PronunciationExerciseListResponse;
import com.us.aivstep.dto.exercise.PronunciationExerciseSummaryResponse;
import com.us.aivstep.dto.exercise.SubmitPronunciationExerciseRequest;
import com.us.aivstep.dto.exercise.SubmitPronunciationExerciseResponse;
import com.us.aivstep.entity.PronunciationExercise;
import com.us.aivstep.entity.PronunciationExerciseHistory;
import com.us.aivstep.enums.exercise.PronunciationExerciseType;
import com.us.aivstep.repository.PronunciationExerciseHistoryRepository;
import com.us.aivstep.repository.PronunciationExerciseRepository;
import com.us.aivstep.service.PronunciationExerciseService;
import java.math.BigDecimal;
import java.math.RoundingMode;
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
public class PronunciationExerciseServiceImpl implements PronunciationExerciseService {

    private final PronunciationExerciseRepository pronunciationExerciseRepository;
    private final PronunciationExerciseHistoryRepository pronunciationExerciseHistoryRepository;

    @Autowired
    public PronunciationExerciseServiceImpl(
        PronunciationExerciseRepository pronunciationExerciseRepository,
        PronunciationExerciseHistoryRepository pronunciationExerciseHistoryRepository
    ) {
        this.pronunciationExerciseRepository = pronunciationExerciseRepository;
        this.pronunciationExerciseHistoryRepository = pronunciationExerciseHistoryRepository;
    }

    /**
     * Lists pronunciation exercises with optional question type filter and priority sorting.
     * Priority: 1. Not done yet, 2. Done longest ago, 3. Sort by id for not done.
     *
     * @param request the list request containing pronunciation ID, pagination, and optional question type filter
     * @return the list response with exercises sorted by priority
     */
    @Override
    @Transactional(readOnly = true)
    public PronunciationExerciseListResponse listExercises(PronunciationExerciseListRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        
        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        Page<PronunciationExercise> exercisePage;
        
        // Apply question type filter if provided and not "all"
        if (request.getQuestionType() != null 
            && !request.getQuestionType().trim().isEmpty() 
            && !request.getQuestionType().trim().equalsIgnoreCase("all")) {
            try {
                PronunciationExerciseType questionType = PronunciationExerciseType.valueOf(
                    request.getQuestionType().trim().toUpperCase());
                exercisePage = pronunciationExerciseRepository.findByPronunciationIdAndTypeWithPriority(
                    request.getPronunciationId(), questionType, userId, pageable);
            } catch (IllegalArgumentException e) {
                // Invalid question type, fall back to all exercises with priority
                exercisePage = pronunciationExerciseRepository.findByPronunciationIdWithPriority(
                    request.getPronunciationId(), userId, pageable);
            }
        } else {
            // No filter or "all" - get all exercises with priority sorting
            exercisePage = pronunciationExerciseRepository.findByPronunciationIdWithPriority(
                request.getPronunciationId(), userId, pageable);
        }

        // Convert to response DTOs
        List<PronunciationExerciseListItemResponse> exerciseList = exercisePage.getContent().stream()
            .map(this::convertToListItemResponse)
            .collect(Collectors.toList());

        PronunciationExerciseListResponse response = new PronunciationExerciseListResponse();
        response.setExercises(exerciseList);
        response.setTotalExercises((int) exercisePage.getTotalElements());
        response.setTotalPages(exercisePage.getTotalPages());
        response.setCurrentPage(exercisePage.getNumber() + 1); // Convert back to 1-based
        response.setPageSize(exercisePage.getSize());

        return response;
    }

    @Override
    @Transactional
    public SubmitPronunciationExerciseResponse submitExercise(SubmitPronunciationExerciseRequest request) {
        Long userId = AuthUtil.getCurrentUserId();

        // Find the exercise
        PronunciationExercise exercise = pronunciationExerciseRepository.findById(request.getPronunciationExerciseId())
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Pronunciation exercise not found"));

        // Calculate score based on transcript similarity (simple implementation)
        // In production, this would use AI/ML for pronunciation scoring
        BigDecimal score = calculateScore(exercise.getQuestion(), request.getUserAnswerTranscript());

        // Generate review (simple implementation)
        // In production, this would use AI to analyze pronunciation
        String review = generateReview(score);

        // Find existing history or create new
        PronunciationExerciseHistory history = pronunciationExerciseHistoryRepository
            .findByLearnerIdAndPronunciationExerciseId(userId, request.getPronunciationExerciseId())
            .orElseGet(() -> PronunciationExerciseHistory.builder()
                .learnerId(userId)
                .pronunciationExerciseId(request.getPronunciationExerciseId())
                .learnedAt(new Date())
                .build());

        // Update history (overwrite existing record)
        history.setUserAnswerTranscript(request.getUserAnswerTranscript());
        history.setUserAnswerAudioUrl(request.getUserAnswerAudioUrl());
        history.setScore(score);
        history.setReview(review);
        history.setLearnedAt(new Date());
        pronunciationExerciseHistoryRepository.save(history);

        // Build response
        SubmitPronunciationExerciseResponse response = new SubmitPronunciationExerciseResponse();
        response.setScore(score);
        response.setReview(review);
        response.setCorrectAnswer(exercise.getQuestion());

        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public PronunciationExerciseSummaryResponse getSummary(Long pronunciationId) {
        Long userId = AuthUtil.getCurrentUserId();

        // Get all exercises for this pronunciation
        List<PronunciationExercise> allExercises =
            pronunciationExerciseRepository.findByPronunciationId(pronunciationId, Pageable.unpaged()).getContent();
        int totalExercises = allExercises.size();

        // Count completed exercises
        Long completedCount = pronunciationExerciseHistoryRepository
            .countCompletedByLearnerIdAndPronunciationId(userId, pronunciationId);

        PronunciationExerciseSummaryResponse response = new PronunciationExerciseSummaryResponse();
        response.setPronunciationId(pronunciationId);
        response.setTotalExercises(totalExercises);
        response.setCompletedCount(completedCount.intValue());

        return response;
    }

    private PronunciationExerciseListItemResponse convertToListItemResponse(PronunciationExercise exercise) {
        PronunciationExerciseListItemResponse item = new PronunciationExerciseListItemResponse();
        item.setId(exercise.getId());
        item.setQuestion(exercise.getQuestion());
        item.setAudioUrl(exercise.getAudioUrl());
        item.setIpa(exercise.getIpa());
        item.setMeaning(exercise.getMeaning());
        item.setLevel(exercise.getLevel() != null ? exercise.getLevel().name() : null);
        item.setType(exercise.getType() != null ? exercise.getType().name() : null);
        return item;
    }

    /**
     * Calculate score based on transcript similarity.
     * Simple implementation - in production, use AI/ML for pronunciation scoring.
     */
    private BigDecimal calculateScore(String correctAnswer, String userAnswer) {
        if (userAnswer == null || userAnswer.trim().isEmpty()) {
            return BigDecimal.ZERO;
        }

        // Simple word-based similarity (Levenshtein distance could be used)
        String correct = correctAnswer != null ? correctAnswer.trim().toLowerCase() : "";
        String user = userAnswer.trim().toLowerCase();

        if (correct.equals(user)) {
            return new BigDecimal("100.00");
        }

        // Simple similarity calculation (can be improved with proper algorithms)
        int maxLength = Math.max(correct.length(), user.length());
        if (maxLength == 0) {
            return BigDecimal.ZERO;
        }

        int commonChars = 0;
        int minLength = Math.min(correct.length(), user.length());
        for (int i = 0; i < minLength; i++) {
            if (correct.charAt(i) == user.charAt(i)) {
                commonChars++;
            }
        }

        double similarity = (double) commonChars / maxLength * 100;
        return BigDecimal.valueOf(similarity).setScale(2, RoundingMode.HALF_UP);
    }

    /**
     * Generate review based on score.
     * Simple implementation - in production, use AI to analyze pronunciation.
     */
    private String generateReview(BigDecimal score) {
        if (score.compareTo(new BigDecimal("80")) >= 0) {
            return "Excellent pronunciation! Keep up the good work.";
        } else if (score.compareTo(new BigDecimal("60")) >= 0) {
            return "Good pronunciation, but there's room for improvement. Practice more.";
        } else if (score.compareTo(new BigDecimal("40")) >= 0) {
            return "Your pronunciation needs improvement. Focus on the correct sounds.";
        } else {
            return "Please practice more. Pay attention to the correct pronunciation.";
        }
    }

    @Override
    @Transactional
    public PronunciationExercise createExercise(CreatePronunciationExerciseRequest request) {
        PronunciationExercise exercise = PronunciationExercise.builder()
            .question(request.getQuestion())
            .audioUrl(request.getAudioUrl())
            .ipa(request.getIpa())
            .meaning(request.getMeaning())
            .topicId(request.getTopicId())
            .level(request.getLevel())
            .type(request.getType())
            .pronunciationId(request.getPronunciationId())
            .build();
        return pronunciationExerciseRepository.save(exercise);
    }

    @Override
    @Transactional
    public PronunciationExercise updateExercise(Long id, UpdatePronunciationExerciseRequest request) {
        PronunciationExercise exercise = pronunciationExerciseRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, PRONUNCIATION_EXERCISE_NOT_FOUND));

        if (request.getQuestion() != null) {
            exercise.setQuestion(request.getQuestion());
        }
        if (request.getAudioUrl() != null) {
            exercise.setAudioUrl(request.getAudioUrl());
        }
        if (request.getIpa() != null) {
            exercise.setIpa(request.getIpa());
        }
        if (request.getMeaning() != null) {
            exercise.setMeaning(request.getMeaning());
        }
        if (request.getTopicId() != null) {
            exercise.setTopicId(request.getTopicId());
        }
        if (request.getLevel() != null) {
            exercise.setLevel(request.getLevel());
        }
        if (request.getType() != null) {
            exercise.setType(request.getType());
        }
        if (request.getPronunciationId() != null) {
            exercise.setPronunciationId(request.getPronunciationId());
        }
        return pronunciationExerciseRepository.save(exercise);
    }

    @Override
    @Transactional
    public void deleteExercise(Long id) {
        PronunciationExercise exercise = pronunciationExerciseRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, PRONUNCIATION_EXERCISE_NOT_FOUND));
        pronunciationExerciseRepository.delete(exercise);
    }

    @Override
    public org.springframework.data.domain.Page<PronunciationExercise> getAllForAdmin(int page, int size) {
        return pronunciationExerciseRepository.findAll(
            org.springframework.data.domain.PageRequest.of(page - 1, size));
    }
}

