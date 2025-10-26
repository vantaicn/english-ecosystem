package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.CreateMultipleChoiceQuestionRequest;
import com.us.aivstep.dto.vstep.MultipleChoiceQuestionDetailResponse;
import com.us.aivstep.dto.vstep.UpdateMultipleChoiceQuestionRequest;
import com.us.aivstep.enums.vstep.EMcqType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for managing multiple choice questions.
 */
public interface MultipleChoiceQuestionService {
    
    /**
     * Create a new multiple choice question.
     */
    MultipleChoiceQuestionDetailResponse createQuestion(CreateMultipleChoiceQuestionRequest request);
    
    /**
     * Get all questions with optional filters.
     */
    Page<MultipleChoiceQuestionDetailResponse> getAllQuestions(
            Long partId, EMcqType type, Pageable pageable);
    
    /**
     * Get question by ID.
     */
    MultipleChoiceQuestionDetailResponse getQuestionById(Long id);
    
    /**
     * Update an existing question.
     */
    MultipleChoiceQuestionDetailResponse updateQuestion(
            Long id, UpdateMultipleChoiceQuestionRequest request);
    
    /**
     * Delete a question.
     */
    void deleteQuestion(Long id);
}
