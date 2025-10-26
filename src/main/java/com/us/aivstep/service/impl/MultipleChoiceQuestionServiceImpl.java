package com.us.aivstep.service.impl;

import com.us.aivstep.dto.vstep.CreateMultipleChoiceQuestionRequest;
import com.us.aivstep.dto.vstep.MultipleChoiceQuestionDetailResponse;
import com.us.aivstep.dto.vstep.UpdateMultipleChoiceQuestionRequest;
import com.us.aivstep.entity.MultipleChoiceQuestion;
import com.us.aivstep.entity.VstepListeningPart;
import com.us.aivstep.entity.VstepReadingPart;
import com.us.aivstep.enums.vstep.EMcqType;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.MultipleChoiceQuestionRepository;
import com.us.aivstep.repository.VstepListeningPartRepository;
import com.us.aivstep.repository.VstepReadingPartRepository;
import com.us.aivstep.service.MultipleChoiceQuestionService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Service implementation for managing multiple choice questions.
 */
@Service
@RequiredArgsConstructor
@Transactional
public class MultipleChoiceQuestionServiceImpl implements MultipleChoiceQuestionService {

    private final MultipleChoiceQuestionRepository questionRepository;
    private final VstepListeningPartRepository listeningPartRepository;
    private final VstepReadingPartRepository readingPartRepository;

    @Override
    public MultipleChoiceQuestionDetailResponse createQuestion(
            CreateMultipleChoiceQuestionRequest request) {
        
        MultipleChoiceQuestion question = MultipleChoiceQuestion.builder()
                .question(request.getQuestion())
                .optionA(request.getOptionA())
                .optionB(request.getOptionB())
                .optionC(request.getOptionC())
                .optionD(request.getOptionD())
                .correctAnswer(request.getCorrectAnswer())
                .explanation(request.getExplanation())
                .questionNumber(request.getQuestionNumber())
                .type(request.getType())
                .topicId(request.getTopicId())
                .build();
        
        // Set the appropriate part based on type
        if (request.getType() == EMcqType.L) {
            VstepListeningPart listeningPart = listeningPartRepository
                    .findById(request.getPartId())
                    .orElseThrow(() -> new ResourceNotFoundException(
                            "Listening part not found with id: " + request.getPartId()));
            question.setListeningPart(listeningPart);
        } else if (request.getType() == EMcqType.R) {
            VstepReadingPart readingPart = readingPartRepository
                    .findById(request.getPartId())
                    .orElseThrow(() -> new ResourceNotFoundException(
                            "Reading part not found with id: " + request.getPartId()));
            question.setReadingPart(readingPart);
        }
        
        MultipleChoiceQuestion savedQuestion = questionRepository.save(question);
        return MultipleChoiceQuestionDetailResponse.fromEntity(savedQuestion);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<MultipleChoiceQuestionDetailResponse> getAllQuestions(
            Long partId, EMcqType type, Pageable pageable) {
        
        Page<MultipleChoiceQuestion> questions;
        
        if (partId != null && type != null) {
            questions = questionRepository.findByPartIdAndType(partId, type, pageable);
        } else if (partId != null) {
            questions = questionRepository.findByPartId(partId, pageable);
        } else if (type != null) {
            questions = questionRepository.findByType(type, pageable);
        } else {
            questions = questionRepository.findAll(pageable);
        }
        
        return questions.map(MultipleChoiceQuestionDetailResponse::fromEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public MultipleChoiceQuestionDetailResponse getQuestionById(Long id) {
        MultipleChoiceQuestion question = questionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Question not found with id: " + id));
        return MultipleChoiceQuestionDetailResponse.fromEntity(question);
    }

    @Override
    public MultipleChoiceQuestionDetailResponse updateQuestion(
            Long id, UpdateMultipleChoiceQuestionRequest request) {
        
        MultipleChoiceQuestion question = questionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Question not found with id: " + id));
        
        // Update only non-null fields
        if (request.getQuestion() != null) {
            question.setQuestion(request.getQuestion());
        }
        if (request.getOptionA() != null) {
            question.setOptionA(request.getOptionA());
        }
        if (request.getOptionB() != null) {
            question.setOptionB(request.getOptionB());
        }
        if (request.getOptionC() != null) {
            question.setOptionC(request.getOptionC());
        }
        if (request.getOptionD() != null) {
            question.setOptionD(request.getOptionD());
        }
        if (request.getCorrectAnswer() != null) {
            question.setCorrectAnswer(request.getCorrectAnswer());
        }
        if (request.getExplanation() != null) {
            question.setExplanation(request.getExplanation());
        }
        if (request.getQuestionNumber() != null) {
            question.setQuestionNumber(request.getQuestionNumber());
        }
        if (request.getTopicId() != null) {
            question.setTopicId(request.getTopicId());
        }
        
        MultipleChoiceQuestion updatedQuestion = questionRepository.save(question);
        return MultipleChoiceQuestionDetailResponse.fromEntity(updatedQuestion);
    }

    @Override
    public void deleteQuestion(Long id) {
        if (!questionRepository.existsById(id)) {
            throw new ResourceNotFoundException("Question not found with id: " + id);
        }
        questionRepository.deleteById(id);
    }
}
