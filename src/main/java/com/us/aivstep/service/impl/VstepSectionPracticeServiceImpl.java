package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeHistoryItem;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeHistoryResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeResultResponse;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeResponse;
import com.us.aivstep.entity.MultipleChoiceQuestion;
import com.us.aivstep.entity.User;
import com.us.aivstep.entity.UserVstepPartAnswer;
import com.us.aivstep.entity.VstepListeningPart;
import com.us.aivstep.entity.VstepReadingPart;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepSectionHistory;
import com.us.aivstep.entity.VstepSpeakingPart;
import com.us.aivstep.entity.VstepWritingPart;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.MultipleChoiceQuestionRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.repository.UserVstepPartAnswerRepository;
import com.us.aivstep.repository.VstepSectionHistoryRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.service.VstepSectionPracticeService;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of VstepSectionPracticeService.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class VstepSectionPracticeServiceImpl implements VstepSectionPracticeService {

    private final VstepSectionRepository sectionRepository;
    private final VstepSectionHistoryRepository sectionHistoryRepository;
    private final UserRepository userRepository;
    private final UserVstepPartAnswerRepository partAnswerRepository;
    private final MultipleChoiceQuestionRepository mcqRepository;
    private final ObjectMapper objectMapper;

    @Override
    @Transactional
    public StartSectionPracticeResponse startPractice(
            StartSectionPracticeRequest request, Long userId) {
        
        // Validate user
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Validate section
        VstepSection section = sectionRepository.findById(request.getSectionId())
            .orElseThrow(() -> new ResourceNotFoundException("Section not found"));
        
        // Create section history (this is our "session" for section practice)
        VstepSectionHistory history = VstepSectionHistory.builder()
            .user(user)
            .section(section)
            .startTime(LocalDateTime.now())
            .status(ETestStatus.IN_PROGRESS)
            .build();
        
        history = sectionHistoryRepository.save(history);
        
        // Get parts information
        List<StartSectionPracticeResponse.PartSummary> partSummaries = 
            buildPartSummaries(section, request.getPartNumbers());
        
        return StartSectionPracticeResponse.builder()
            .historyId(history.getId())
            .sectionId(section.getId())
            .sectionName(section.getName())
            .skill(section.getSkill())
            .startTime(history.getStartTime())
            .durationMinutes(section.getDurationMinutes())
            .parts(partSummaries)
            .build();
    }

    
    @Override
    @Transactional
    public SubmitSectionPracticeResponse submitPractice(
            Long historyId, SubmitSectionPracticeRequest request, Long userId) {
        
        // Find history
        VstepSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        // Verify ownership
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to submit this session");
        }
        
        // Verify session is in progress
        if (history.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Practice session is not in progress");
        }
        
        VstepSection section = history.getSection();
        EVstepSkill skill = section.getSkill();
        
        // Determine if this is MCQ or Free Text based on skill
        boolean isMultipleChoice = (skill == EVstepSkill.L || skill == EVstepSkill.R);
        
        // Process answers and calculate scores
        List<SubmitSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
        boolean hasUnscored = false;
        double totalScore = 0.0;
        int scoredParts = 0;
        
        for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
            SubmitSectionPracticeResponse.PartResult partResult;
            
            // Validate request based on skill type
            if (isMultipleChoice) {
                // For L/R: mcqAnswers is required
                if (partAnswer.getMcqAnswers() == null || partAnswer.getMcqAnswers().isEmpty()) {
                    throw new IllegalArgumentException(
                        String.format("MCQ answers are required for %s (part %d)", 
                            skill, partAnswer.getPartNumber()));
                }
                
                partResult = scoreMultipleChoicePart(history, partAnswer);
                totalScore += partResult.getScore();
                scoredParts++;
                
            } else {
                // For W/S: freeTextAnswer is required
                if (partAnswer.getFreeTextAnswer() == null 
                    || partAnswer.getFreeTextAnswer().trim().isEmpty()) {
                    throw new IllegalArgumentException(
                        String.format("Free text answer is required for %s (part %d)", 
                            skill, partAnswer.getPartNumber()));
                }
                
                partResult = saveFreeTextPart(history, partAnswer);
                hasUnscored = true;
            }
            
            partResults.add(partResult);
        }
        
        // Calculate overall score
        Double overallScore = scoredParts > 0 ? totalScore / scoredParts : null;
        
        // Update history
        history.setEndTime(request.getSubmitTime());
        history.setStatus(hasUnscored ? ETestStatus.IN_PROGRESS : ETestStatus.COMPLETED);
        if (overallScore != null) {
            history.setScore(BigDecimal.valueOf(overallScore).setScale(2, RoundingMode.HALF_UP));
        }
        
        sectionHistoryRepository.save(history);
        
        log.info("Submitted practice session {} for user {}, skill: {}, scored parts: {}/{}", 
            historyId, userId, skill, scoredParts, partResults.size());
        
        return SubmitSectionPracticeResponse.builder()
            .historyId(history.getId())
            .status(history.getStatus().name())
            .submitTime(request.getSubmitTime())
            .partResults(partResults)
            .overallScore(overallScore)
            .reviewAvailable(!hasUnscored)
            .build();
    }

    @Override
    public SectionPracticeResultResponse getDetailedResults(Long historyId, Long userId) {
        
        // Find history
        VstepSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice history not found"));
        
        // Verify ownership
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to view this history");
        }
        
        VstepSection section = history.getSection();
        EVstepSkill skill = section.getSkill();
        
        // Get user's answers
        List<UserVstepPartAnswer> userAnswers = partAnswerRepository
            .findBySectionHistoryId(historyId);
        
        // Build parts with questions, answers, and reviews
        List<SectionPracticeResultResponse.PartResult> partResults = new ArrayList<>();
        
        for (UserVstepPartAnswer userAnswer : userAnswers) {
            // Use the individual answer's type instead of section's overall skill
            EVstepSkill answerSkill = userAnswer.getType();
            
            List<SectionPracticeResultResponse.QuestionResult> questionResults = 
                buildQuestionResults(section, userAnswer, answerSkill);
            
            partResults.add(SectionPracticeResultResponse.PartResult.builder()
                .partNumber(userAnswers.indexOf(userAnswer) + 1)
                .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer.getReview())
                .type(userAnswer.getType())
                .questions(questionResults)
                .build());
        }
        
        return SectionPracticeResultResponse.builder()
            .historyId(historyId)
            .section(SectionPracticeResultResponse.SectionInfo.builder()
                .sectionId(section.getId())
                .sectionName(section.getName())
                .skill(skill)
                .build())
            .startTime(history.getStartTime())
            .endTime(history.getEndTime())
            .score(history.getScore() != null ? history.getScore().doubleValue() : null)
            .overallReview(history.getReview())
            .status(history.getStatus().name())
            .parts(partResults)
            .build();
    }

    @Override
    @Transactional
    public void cancelPractice(Long historyId, Long userId) {
        VstepSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        // Verify ownership
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to cancel this session");
        }
        
        // Verify session is in progress
        if (history.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Cannot cancel a session that is not in progress");
        }
        
        // Update status to cancelled
        history.setStatus(ETestStatus.CANCELLED);
        history.setEndTime(LocalDateTime.now());
        sectionHistoryRepository.save(history);
    }

    @Override
    public SectionPracticeHistoryResponse getPracticeHistory(
            Long userId, Long sectionId, int page, int size) {
        
        Pageable pageable = PageRequest.of(page, size);
        Page<VstepSectionHistory> historyPage;
        
        if (sectionId != null) {
            historyPage = sectionHistoryRepository
                .findByUserIdAndSectionIdOrderByStartTimeDesc(userId, sectionId, pageable);
        } else {
            historyPage = sectionHistoryRepository
                .findByUserIdOrderByStartTimeDesc(userId, pageable);
        }
        
        List<SectionPracticeHistoryItem> items = historyPage.stream()
            .map(this::mapToHistoryItem)
            .collect(Collectors.toList());
        
        return SectionPracticeHistoryResponse.builder()
            .items(items)
            .currentPage(page)
            .pageSize(size)
            .totalItems(historyPage.getTotalElements())
            .totalPages(historyPage.getTotalPages())
            .build();
    }

    // ========================================================================
    // Helper Methods
    // ========================================================================
    
    /**
     * Build part summaries based on section skill type.
     */
    private List<StartSectionPracticeResponse.PartSummary> buildPartSummaries(
            VstepSection section, List<Integer> partNumbers) {
        
        List<StartSectionPracticeResponse.PartSummary> summaries = new ArrayList<>();
        EVstepSkill skill = section.getSkill();
        
        switch (skill) {
            case L -> {
                List<VstepListeningPart> parts = section.getListeningParts();
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildListeningPartSummary(parts.get(i), partNum));
                    }
                }
            }
            case R -> {
                List<VstepReadingPart> parts = section.getReadingParts();
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildReadingPartSummary(parts.get(i), partNum));
                    }
                }
            }
            case W -> {
                List<VstepWritingPart> parts = section.getWritingParts();
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildWritingPartSummary(parts.get(i), partNum));
                    }
                }
            }
            case S -> {
                List<VstepSpeakingPart> parts = section.getSpeakingParts();
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildSpeakingPartSummary(parts.get(i), partNum));
                    }
                }
            }
            default -> throw new IllegalArgumentException("Unsupported skill type: " + skill);
        }
        
        return summaries;
    }
    
    /**
     * Check if a part should be included based on filter.
     */
    private boolean shouldIncludePart(int partNumber, List<Integer> partNumbers) {
        return partNumbers == null || partNumbers.isEmpty() || partNumbers.contains(partNumber);
    }
    
    /**
     * Build summary for a Listening part with questions.
     */
    private StartSectionPracticeResponse.PartSummary buildListeningPartSummary(
            VstepListeningPart part, int partNumber) {
        
        // Fetch questions for this listening part
        List<MultipleChoiceQuestion> questions = mcqRepository.findByListeningPartId(part.getId());
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .audioUrl(part.getAudioUrl())
            .questions(mapToQuestionDetails(questions))
            .build();
    }
    
    /**
     * Build summary for a Reading part with questions.
     */
    private StartSectionPracticeResponse.PartSummary buildReadingPartSummary(
            VstepReadingPart part, int partNumber) {
        
        // Fetch questions for this reading part
        List<MultipleChoiceQuestion> questions = mcqRepository.findByReadingPartId(part.getId());
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .passage(part.getPassage())
            .questions(mapToQuestionDetails(questions))
            .build();
    }
    
    /**
     * Build summary for a Writing part (no questions, just task description).
     */
    private StartSectionPracticeResponse.PartSummary buildWritingPartSummary(
            VstepWritingPart part, int partNumber) {
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(1)  // Writing tasks are typically 1 per part
            .taskDescription(part.getDescription())  // ✅ Fixed: description not taskDescription
            .build();
    }
    
    /**
     * Build summary for a Speaking part (no questions, just task description).
     */
    private StartSectionPracticeResponse.PartSummary buildSpeakingPartSummary(
            VstepSpeakingPart part, int partNumber) {
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(1)  // Speaking tasks are typically 1 per part
            .taskDescription(part.getDescription())  // ✅ Fixed: description not taskDescription
            .build();
    }
    
    /**
     * Map MCQ questions to QuestionDetail DTOs.
     * IMPORTANT: Does NOT include correctAnswer for security.
     */
    private List<StartSectionPracticeResponse.QuestionDetail> mapToQuestionDetails(
            List<MultipleChoiceQuestion> questions) {
        
        return questions.stream()
            .map(q -> StartSectionPracticeResponse.QuestionDetail.builder()
                .questionId(q.getId())
                .questionNumber(q.getQuestionNumber())
                .questionText(q.getQuestion())
                .optionA(q.getOptionA())
                .optionB(q.getOptionB())
                .optionC(q.getOptionC())
                .optionD(q.getOptionD())
                // SECURITY: NO correctAnswer field
                .build())
            .collect(Collectors.toList());
    }
    
    private SubmitSectionPracticeResponse.PartResult scoreMultipleChoicePart(
            VstepSectionHistory history, SubmitSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        Map<String, String> userAnswers = partAnswer.getMcqAnswers();
        EVstepSkill skill = history.getSection().getSkill();
        
        // Fetch questions based on part_id and skill type
        List<MultipleChoiceQuestion> questions;
        if (skill == EVstepSkill.L) {
            questions = mcqRepository.findByListeningPartId(partAnswer.getPartId());
        } else if (skill == EVstepSkill.R) {
            questions = mcqRepository.findByReadingPartId(partAnswer.getPartId());
        } else {
            throw new IllegalArgumentException("Invalid skill type for MCQ: " + skill);
        }
        
        // Build correct answers map (questionNumber -> correctAnswer)
        Map<String, String> correctAnswers = questions.stream()
            .collect(Collectors.toMap(
                q -> String.valueOf(q.getQuestionNumber()),
                q -> q.getCorrectAnswer().name()
            ));
        
        // Compare user answers with correct answers
        int correctCount = 0;
        for (Map.Entry<String, String> entry : userAnswers.entrySet()) {
            String questionNum = entry.getKey();
            String userAnswer = entry.getValue();
            String correctAnswer = correctAnswers.get(questionNum);
            
            if (userAnswer != null && correctAnswer != null 
                && userAnswer.equalsIgnoreCase(correctAnswer)) {
                correctCount++;
            }
        }
        
        // Calculate score (out of 10)
        double score = userAnswers.isEmpty() ? 0.0 
            : (double) correctCount / userAnswers.size() * 10.0;
        
        // Save answers with correct JSON format
        try {
            UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
                .sectionHistory(history)
                .answer(objectMapper.writeValueAsString(userAnswers))  // Save as {"1": "A", "2": "B"}
                .score(BigDecimal.valueOf(score).setScale(2, RoundingMode.HALF_UP))
                .type(skill)
                .partId(partAnswer.getPartId())  // Set part_id
                .build();
            
            partAnswerRepository.save(partAnswerEntity);
        } catch (JsonProcessingException e) {
            log.error("Error serializing MCQ answers for partId: {}", partAnswer.getPartId(), e);
            throw new RuntimeException("Failed to save answers", e);
        }
        
        return SubmitSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .correctCount(correctCount)
            .totalQuestions(userAnswers.size())
            .score(score)
            .scored(true)
            .build();
    }

    private SubmitSectionPracticeResponse.PartResult saveFreeTextPart(
            VstepSectionHistory history, SubmitSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        String answerText = partAnswer.getFreeTextAnswer();
        EVstepSkill skill = history.getSection().getSkill();
        
        // Save answer as plain text for later AI scoring
        UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
            .sectionHistory(history)
            .answer(answerText)  // Save as plain text
            .type(skill)
            .partId(partAnswer.getPartId())  // Set part_id
            .build();
        
        partAnswerRepository.save(partAnswerEntity);
        
        log.info("Saved free text answer for skill: {}, partId: {}, will be scored by AI later", 
            skill, partAnswer.getPartId());
        
        // Return result indicating scoring is pending
        return SubmitSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .totalQuestions(1)  // Free text is typically 1 question per part
            .scored(false)
            .build();
    }
    
    private SectionPracticeHistoryItem mapToHistoryItem(VstepSectionHistory history) {
        Long durationSeconds = null;
        if (history.getStartTime() != null && history.getEndTime() != null) {
            durationSeconds = Duration.between(
                history.getStartTime(), history.getEndTime()
            ).getSeconds();
        }
        
        Double score = history.getScore() != null 
            ? history.getScore().doubleValue() : null;
        
        return SectionPracticeHistoryItem.builder()
            .historyId(history.getId())
            .sectionId(history.getSection().getId())
            .sectionName(history.getSection().getName())
            .skill(history.getSection().getSkill())
            .startTime(history.getStartTime())
            .submitTime(history.getEndTime())
            .durationSeconds(durationSeconds)
            .status(history.getStatus().name())
            .score(score)
            .build();
    }
    
    /**
     * Build question results with original questions, correct answers, and user answers.
     */
    private List<SectionPracticeResultResponse.QuestionResult> buildQuestionResults(
            VstepSection section, UserVstepPartAnswer userAnswer, EVstepSkill skill) {
        
        List<SectionPracticeResultResponse.QuestionResult> questionResults = new ArrayList<>();
        
        try {
            // Parse user's submitted answers
            String answerJson = userAnswer.getAnswer();
            
            if (answerJson == null || answerJson.trim().isEmpty()) {
                log.warn("Answer JSON is empty for user answer ID: {}", userAnswer.getId());
                return questionResults;
            }
            
            // For multiple choice questions (Listening/Reading)
            if (skill == EVstepSkill.L || skill == EVstepSkill.R) {
                try {
                    // Parse as JSON object {"1": "A", "2": "B", ...}
                    Map<String, String> answersMap = objectMapper.readValue(answerJson, 
                        new com.fasterxml.jackson.core.type.TypeReference<Map<String, String>>() {});
                    
                    // Get all questions for this section and group by part
                    Map<Long, List<MultipleChoiceQuestion>> questionsByPart = new HashMap<>();
                    Map<Long, String> partAudioUrls = new HashMap<>(); // For listening
                    Map<Long, String> partPassages = new HashMap<>(); // For reading
                    
                    if (skill == EVstepSkill.L) {
                        // Get all listening parts for this section
                        section.getListeningParts().forEach(part -> {
                            List<MultipleChoiceQuestion> questions = 
                                mcqRepository.findByListeningPartId(part.getId());
                            questions.forEach(q -> {
                                questionsByPart
                                    .computeIfAbsent(part.getId(), k -> new ArrayList<>())
                                    .add(q);
                            });
                            partAudioUrls.put(part.getId(), part.getAudioUrl());
                        });
                    } else {
                        // Get all reading parts for this section
                        section.getReadingParts().forEach(part -> {
                            List<MultipleChoiceQuestion> questions = 
                                mcqRepository.findByReadingPartId(part.getId());
                            questions.forEach(q -> {
                                questionsByPart
                                    .computeIfAbsent(part.getId(), k -> new ArrayList<>())
                                    .add(q);
                            });
                            partPassages.put(part.getId(), part.getPassage());
                        });
                    }
                    
                    // Flatten all questions and create a map by question number
                    Map<Integer, MultipleChoiceQuestion> questionsMap = new HashMap<>();
                    Map<Integer, Long> questionToPartMap = new HashMap<>(); // Track which part each question belongs to
                    
                    for (Map.Entry<Long, List<MultipleChoiceQuestion>> entry : questionsByPart.entrySet()) {
                        Long partId = entry.getKey();
                        for (MultipleChoiceQuestion q : entry.getValue()) {
                            questionsMap.put(q.getQuestionNumber(), q);
                            questionToPartMap.put(q.getQuestionNumber(), partId);
                        }
                    }
                    
                    // Build results for each user answer
                    for (Map.Entry<String, String> entry : answersMap.entrySet()) {
                        int questionNum = Integer.parseInt(entry.getKey());
                        String userAns = entry.getValue();
                        
                        MultipleChoiceQuestion question = questionsMap.get(questionNum);
                        Long partId = questionToPartMap.get(questionNum);
                        
                        if (question != null) {
                            boolean isCorrect = question.getCorrectAnswer() != null 
                                && question.getCorrectAnswer().name().equals(userAns);
                            
                            questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
                                .questionId((long) questionNum)
                                .questionText(question.getQuestion())
                                .questionType("multiple_choice")
                                .optionA(question.getOptionA())
                                .optionB(question.getOptionB())
                                .optionC(question.getOptionC())
                                .optionD(question.getOptionD())
                                .correctAnswer(question.getCorrectAnswer() != null 
                                    ? question.getCorrectAnswer().name() : null)
                                .userAnswer(userAns)
                                .isCorrect(isCorrect)
                                .explanation(question.getExplanation())
                                .audioUrl(partId != null ? partAudioUrls.get(partId) : null)
                                .passage(partId != null ? partPassages.get(partId) : null)
                                .build());
                        } else {
                            // Question not found in database, use placeholder
                            log.warn("Question {} not found in database for section {}", 
                                questionNum, section.getId());
                            questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
                                .questionId((long) questionNum)
                                .questionText("Question " + questionNum)
                                .questionType("multiple_choice")
                                .userAnswer(userAns)
                                .build());
                        }
                    }
                } catch (JsonProcessingException e) {
                    log.error("Failed to parse L/R answer as JSON: {}", answerJson, e);
                }
            } else {
                // For free text questions (Writing/Speaking)
                // Answer is stored as plain text, not JSON
                questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
                    .questionId(1L)
                    .questionText("Response") 
                    .questionType("free_text")
                    .userAnswer(answerJson)
                    .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                    .build());
            }
            
        } catch (Exception e) {
            log.error("Error building question results for answer ID {}", userAnswer.getId(), e);
        }
        
        return questionResults;
    }
}
