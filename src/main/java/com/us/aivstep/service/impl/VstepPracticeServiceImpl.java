package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.dto.vstep.practice.PartAnswerRequest;
import com.us.aivstep.dto.vstep.practice.PartResultResponse;
import com.us.aivstep.dto.vstep.practice.PracticePartDetail;
import com.us.aivstep.dto.vstep.practice.PracticeSectionSummary;
import com.us.aivstep.dto.vstep.practice.SectionAnswerRequest;
import com.us.aivstep.dto.vstep.practice.SectionDetailRequest;
import com.us.aivstep.dto.vstep.practice.SectionResultResponse;
import com.us.aivstep.dto.vstep.practice.StartPracticeRequest;
import com.us.aivstep.dto.vstep.practice.StartPracticeResponse;
import com.us.aivstep.dto.vstep.practice.SubmitPracticeRequest;
import com.us.aivstep.dto.vstep.practice.SubmitPracticeResponse;
import com.us.aivstep.entity.FullVstepTestHistory;
import com.us.aivstep.entity.MultipleChoiceQuestion;
import com.us.aivstep.entity.Test;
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
import com.us.aivstep.repository.FullVstepTestHistoryRepository;
import com.us.aivstep.repository.MultipleChoiceQuestionRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.repository.UserVstepPartAnswerRepository;
import com.us.aivstep.repository.VstepListeningPartRepository;
import com.us.aivstep.repository.VstepReadingPartRepository;
import com.us.aivstep.repository.VstepSectionHistoryRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepSpeakingPartRepository;
import com.us.aivstep.repository.VstepWritingPartRepository;
import com.us.aivstep.service.VstepPracticeService;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of VstepPracticeService.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class VstepPracticeServiceImpl implements VstepPracticeService {
    
    private final TestRepository testRepository;
    private final VstepSectionRepository vstepSectionRepository;
    private final UserRepository userRepository;
    private final FullVstepTestHistoryRepository fullTestHistoryRepository;
    private final VstepSectionHistoryRepository sectionHistoryRepository;
    private final UserVstepPartAnswerRepository partAnswerRepository;
    private final MultipleChoiceQuestionRepository mcqRepository;
    private final VstepListeningPartRepository listeningPartRepository;
    private final VstepReadingPartRepository readingPartRepository;
    private final VstepWritingPartRepository writingPartRepository;
    private final VstepSpeakingPartRepository speakingPartRepository;
    private final ObjectMapper objectMapper;
    
    @Override
    @Transactional
    public StartPracticeResponse startPractice(StartPracticeRequest request, Long userId) {
        log.info("Starting VSTEP practice for user {} with test {}", userId, request.getTestId());
        
        // Validate user
        final User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Validate test
        Test test = testRepository.findById(request.getTestId())
            .orElseThrow(() -> new ResourceNotFoundException("Test not found"));
        
        // Increment attempt count
        test.setAttemptCount(test.getAttemptCount() + 1);
        testRepository.save(test);
        log.info("Incremented attempt count for test {} to {}", test.getId(), test.getAttemptCount());
        
        // Get all sections of the test
        List<VstepSection> allSections = vstepSectionRepository.findByTestId(test.getId());
        
        // Determine which sections to include
        List<VstepSection> selectedSections = filterSections(allSections, request);
        
        // Create full test history (this will be our "session")
        FullVstepTestHistory fullHistory = FullVstepTestHistory.builder()
            .user(user)
            .test(test)
            .startTime(LocalDateTime.now())
            .status(ETestStatus.IN_PROGRESS)
            .build();
        
        fullHistory = fullTestHistoryRepository.save(fullHistory);
        log.info("Created full test history with ID: {}", fullHistory.getId());
        
        // Create section histories and build full details
        List<PracticeSectionSummary> sectionSummaries = new ArrayList<>();
        int totalDuration = 0;
        
        for (VstepSection section : selectedSections) {
            // Create section history FIRST
            VstepSectionHistory sectionHistory = VstepSectionHistory.builder()
                .user(user)
                .section(section)
                .fullTestHistory(fullHistory)
                .startTime(LocalDateTime.now())
                .status(ETestStatus.IN_PROGRESS)
                .build();
            
            sectionHistory = sectionHistoryRepository.save(sectionHistory);
            log.info("Created section history {} for section {} ({})", 
                sectionHistory.getId(), section.getId(), section.getSkill());
            
            // Get selected parts for this section
            List<Integer> selectedParts = getSelectedPartsForSection(
                section.getSkill(), request.getSectionDetails()
            );
            
            // If no parts specified, get all parts
            if (selectedParts == null || selectedParts.isEmpty()) {
                selectedParts = getAllPartNumbersReal(section);
            }
            
            // Build full part details with questions
            List<PracticePartDetail> parts = buildSectionParts(section, selectedParts);
            
            // Build summary
            PracticeSectionSummary summary = PracticeSectionSummary.builder()
                .sectionId(section.getId())
                .sectionHistoryId(sectionHistory.getId())  // NEW
                .skill(section.getSkill().name())
                .name(section.getName())
                .durationMinutes(section.getDurationMinutes())
                .parts(parts)  // NEW - full details
                .build();
            
            sectionSummaries.add(summary);
            totalDuration += section.getDurationMinutes();
        }
        
        // Determine practice type
        String practiceType = determinePracticeType(selectedSections.size(), allSections.size(), request);
        
        log.info("Practice started: type={}, sections={}, totalDuration={}", 
            practiceType, sectionSummaries.size(), totalDuration);
        
        return StartPracticeResponse.builder()
            .historyId(fullHistory.getId())  // Use history ID as session ID
            .type(practiceType)
            .testId(test.getId())
            .testName(test.getName())
            .startTime(fullHistory.getStartTime())
            .sections(sectionSummaries)
            .estimatedDuration(totalDuration)
            .build();
    }
    
    @Override
    @Transactional
    public SubmitPracticeResponse submitPractice(
            Long historyId, SubmitPracticeRequest request, Long userId) {
        
        // Find session
        FullVstepTestHistory fullHistory = fullTestHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        // Verify ownership
        if (!fullHistory.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to submit this session");
        }
        
        // Check if already submitted
        if (fullHistory.getStatus() == ETestStatus.COMPLETED) {
            throw new IllegalStateException("Practice session already submitted");
        }
        
        // Process each section's answers
        List<SectionResultResponse> sectionResults = new ArrayList<>();
        BigDecimal totalScore = BigDecimal.ZERO;
        int scoredSectionsCount = 0;
        boolean hasUnscored = false;
        
        for (SectionAnswerRequest sectionAnswer : request.getSections()) {
            // Find section history by ID (from request)
            VstepSectionHistory sectionHistory = sectionHistoryRepository
                .findById(sectionAnswer.getSectionHistoryId())
                .orElseThrow(() -> new ResourceNotFoundException("Section history not found"));
            
            // Verify it belongs to this full test history
            if (!sectionHistory.getFullTestHistory().getId().equals(fullHistory.getId())) {
                throw new IllegalStateException("Section history does not belong to this test session");
            }
            
            // Process answers and calculate scores
            SectionResultResponse sectionResult = processSectionAnswers(
                sectionHistory, sectionAnswer, request.getSubmitTime()
            );
            
            sectionResults.add(sectionResult);
            
            // Add to total score if available
            if (sectionResult.getScore() != null) {
                totalScore = totalScore.add(sectionResult.getScore());
                scoredSectionsCount++;
            } else {
                hasUnscored = true;
            }
        }
        
        // Calculate overall score
        BigDecimal overallScore = scoredSectionsCount > 0 
            ? totalScore.divide(BigDecimal.valueOf(scoredSectionsCount), 2, RoundingMode.HALF_UP)
            : null;
        
        // Update full test history
        fullHistory.setEndTime(request.getSubmitTime());
        fullHistory.setScore(overallScore);
        fullHistory.setStatus(ETestStatus.COMPLETED);
        fullTestHistoryRepository.save(fullHistory);
        
        return SubmitPracticeResponse.builder()
            .historyId(fullHistory.getId())
            .status(ETestStatus.COMPLETED.name())
            .submitTime(request.getSubmitTime())
            .sections(sectionResults)
            .overallScore(overallScore)
            .reviewAvailable(!hasUnscored)
            .build();
    }
    
    @Override
    public Object getDetailedResults(Long historyId, Boolean includeReview, 
                                     Boolean includeAnswers, Boolean includeExplanations, Long userId) {
        // Find history
        FullVstepTestHistory fullHistory = fullTestHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice history not found"));
        
        // Verify ownership
        if (!fullHistory.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to view this history");
        }
        
        // Build detailed results (simplified)
        Map<String, Object> results = new HashMap<>();
        results.put("historyId", historyId);
        results.put("status", fullHistory.getStatus().name());
        results.put("score", fullHistory.getScore());
        
        if (includeReview != null && includeReview) {
            results.put("review", fullHistory.getReview());
        }
        
        // Get section details
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(historyId);
        
        results.put("sections", buildDetailedSectionResults(
            sectionHistories, includeReview, includeAnswers, includeExplanations
        ));
        
        return results;
    }
    
    @Override
    @Transactional
    public void cancelPractice(Long historyId, Long userId) {
        FullVstepTestHistory fullHistory = fullTestHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        // Verify ownership
        if (!fullHistory.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to cancel this session");
        }
        
        // Update status
        fullHistory.setStatus(ETestStatus.CANCELLED);
        fullHistory.setEndTime(LocalDateTime.now());
        fullTestHistoryRepository.save(fullHistory);
        
        // Update section histories
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(fullHistory.getId());
        
        for (VstepSectionHistory sectionHistory : sectionHistories) {
            sectionHistory.setStatus(ETestStatus.CANCELLED);
            sectionHistory.setEndTime(LocalDateTime.now());
        }
        
        sectionHistoryRepository.saveAll(sectionHistories);
    }
    
    @Override
    @Transactional(readOnly = true)
    public Object getPracticeHistory(Long userId, int page, int size) {
        // Verify user exists
        userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Get all test histories for this user with pagination
        org.springframework.data.domain.Pageable pageable = 
            org.springframework.data.domain.PageRequest.of(page, size, 
                org.springframework.data.domain.Sort.by("startTime").descending());
        
        org.springframework.data.domain.Page<FullVstepTestHistory> historyPage = 
            fullTestHistoryRepository.findByUserId(userId, pageable);
        
        List<com.us.aivstep.dto.vstep.practice.PracticeHistoryItem> items = 
            historyPage.getContent().stream()
            .map(this::mapToHistoryItem)
            .toList();
        
        com.us.aivstep.dto.vstep.practice.PracticeHistoryResponse response = 
            com.us.aivstep.dto.vstep.practice.PracticeHistoryResponse.builder()
            .items(items)
            .currentPage(page)
            .pageSize(size)
            .totalItems(historyPage.getTotalElements())
            .totalPages(historyPage.getTotalPages())
            .build();
        
        return response;
    }
    
    private com.us.aivstep.dto.vstep.practice.PracticeHistoryItem mapToHistoryItem(
            FullVstepTestHistory history) {
        // Get section summaries
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(history.getId());
        
        // Calculate section scores map
        Map<String, BigDecimal> sectionScores = sectionHistories.stream()
            .filter(sh -> sh.getScore() != null)
            .collect(Collectors.toMap(
                sh -> sh.getSection().getSkill().name(),
                VstepSectionHistory::getScore
            ));
        
        // Calculate duration in minutes
        Integer duration = null;
        if (history.getStartTime() != null && history.getEndTime() != null) {
            duration = (int) java.time.Duration.between(
                history.getStartTime(), history.getEndTime()
            ).toMinutes();
        }
        
        // Determine practice type
        String practiceType = sectionHistories.size() == 4 ? "FULL_TEST" 
            : sectionHistories.size() == 1 ? "SINGLE_SECTION" 
            : "PARTIAL_SECTIONS";
        
        return com.us.aivstep.dto.vstep.practice.PracticeHistoryItem.builder()
            .historyId(history.getId())
            .testId(history.getTest().getId())
            .testName(history.getTest().getName())
            .type(practiceType)
            .startTime(history.getStartTime())
            .submitTime(history.getEndTime())
            .duration(duration)
            .status(history.getStatus().name())
            .overallScore(history.getScore())
            .sectionScores(sectionScores)
            .build();
    }
    
    // ==================== HELPER METHODS ====================
    
    // ==================== PART BUILDING METHODS ====================
    
    /**
     * Build section parts with full details based on skill type.
     */
    private List<PracticePartDetail> buildSectionParts(VstepSection section, List<Integer> partNumbers) {
        EVstepSkill skill = section.getSkill();
        
        return switch (skill) {
            case L -> buildListeningParts(section, partNumbers);
            case R -> buildReadingParts(section, partNumbers);
            case W -> buildWritingParts(section, partNumbers);
            case S -> buildSpeakingParts(section, partNumbers);
        };
    }
    
    /**
     * Build Listening parts with questions.
     */
    private List<PracticePartDetail> buildListeningParts(VstepSection section, List<Integer> partNumbers) {
        List<VstepListeningPart> parts = listeningPartRepository.findBySectionId(section.getId());
        parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        return parts.stream()
            .filter(part -> shouldIncludePart(Integer.parseInt(part.getPartNumber()), partNumbers))
            .map(part -> {
                // Map questions
                List<PracticePartDetail.QuestionDetail> questions = part.getQuestions().stream()
                    .map(q -> PracticePartDetail.QuestionDetail.builder()
                        .questionId(q.getId())
                        .questionNumber(q.getQuestionNumber())
                        .questionText(q.getQuestion())  // Fixed: question field
                        .optionA(q.getOptionA())
                        .optionB(q.getOptionB())
                        .optionC(q.getOptionC())
                        .optionD(q.getOptionD())
                        // NO correctAnswer - security
                        .build())
                    .toList();
                
                return PracticePartDetail.builder()
                    .partId(part.getId())
                    .partNumber(Integer.parseInt(part.getPartNumber()))
                    .audioUrl(part.getAudioUrl())  // Fixed: audioUrl field
                    .transcript(part.getTranscript())
                    .questionCount(questions.size())
                    .questions(questions)
                    .build();
            })
            .toList();
    }
    
    /**
     * Build Reading parts with questions.
     */
    private List<PracticePartDetail> buildReadingParts(VstepSection section, List<Integer> partNumbers) {
        List<VstepReadingPart> parts = readingPartRepository.findBySectionId(section.getId());
        parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        return parts.stream()
            .filter(part -> shouldIncludePart(Integer.parseInt(part.getPartNumber()), partNumbers))
            .map(part -> {
                // Map questions
                List<PracticePartDetail.QuestionDetail> questions = part.getQuestions().stream()
                    .map(q -> PracticePartDetail.QuestionDetail.builder()
                        .questionId(q.getId())
                        .questionNumber(q.getQuestionNumber())
                        .questionText(q.getQuestion())  // Fixed: question field
                        .optionA(q.getOptionA())
                        .optionB(q.getOptionB())
                        .optionC(q.getOptionC())
                        .optionD(q.getOptionD())
                        // NO correctAnswer - security
                        .build())
                    .toList();
                
                return PracticePartDetail.builder()
                    .partId(part.getId())
                    .partNumber(Integer.parseInt(part.getPartNumber()))
                    .passage(part.getPassage())
                    .questionCount(questions.size())
                    .questions(questions)
                    .build();
            })
            .toList();
    }
    
    /**
     * Build Writing parts.
     */
    private List<PracticePartDetail> buildWritingParts(VstepSection section, List<Integer> partNumbers) {
        List<VstepWritingPart> parts = writingPartRepository.findBySectionId(section.getId());
        parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        return parts.stream()
            .filter(part -> shouldIncludePart(Integer.parseInt(part.getPartNumber()), partNumbers))
            .map(part -> PracticePartDetail.builder()
                .partId(part.getId())
                .partNumber(Integer.parseInt(part.getPartNumber()))
                .taskDescription(part.getDescription())
                .sample(part.getSample())
                .questionCount(1)  // Writing tasks count as 1 question
                .build())
            .toList();
    }
    
    /**
     * Build Speaking parts.
     */
    private List<PracticePartDetail> buildSpeakingParts(VstepSection section, List<Integer> partNumbers) {
        List<VstepSpeakingPart> parts = speakingPartRepository.findBySectionId(section.getId());
        parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        return parts.stream()
            .filter(part -> shouldIncludePart(Integer.parseInt(part.getPartNumber()), partNumbers))
            .map(part -> PracticePartDetail.builder()
                .partId(part.getId())
                .partNumber(Integer.parseInt(part.getPartNumber()))
                .taskDescription(part.getDescription())
                .questionCount(1)  // Speaking tasks count as 1 question
                .build())
            .toList();
    }
    
    /**
     * Check if a part should be included based on filter.
     */
    private boolean shouldIncludePart(int partNumber, List<Integer> partNumbers) {
        return partNumbers == null || partNumbers.isEmpty() || partNumbers.contains(partNumber);
    }
    
    /**
     * Get all part numbers for a section (real implementation).
     */
    private List<Integer> getAllPartNumbersReal(VstepSection section) {
        return switch (section.getSkill()) {
            case L -> listeningPartRepository.findBySectionId(section.getId()).stream()
                .map(p -> Integer.parseInt(p.getPartNumber()))
                .toList();
            case R -> readingPartRepository.findBySectionId(section.getId()).stream()
                .map(p -> Integer.parseInt(p.getPartNumber()))
                .toList();
            case W -> writingPartRepository.findBySectionId(section.getId()).stream()
                .map(p -> Integer.parseInt(p.getPartNumber()))
                .toList();
            case S -> speakingPartRepository.findBySectionId(section.getId()).stream()
                .map(p -> Integer.parseInt(p.getPartNumber()))
                .toList();
        };
    }
    
    // ==================== HELPER METHODS ====================
    
    private List<VstepSection> filterSections(List<VstepSection> allSections, 
                                               StartPracticeRequest request) {
        if (request.getSections() == null || request.getSections().isEmpty()) {
            return allSections;  // Full test
        }
        
        return allSections.stream()
            .filter(s -> request.getSections().contains(s.getSkill()))
            .collect(Collectors.toList());
    }
    
    private List<Integer> getSelectedPartsForSection(EVstepSkill skill, 
                                                      List<SectionDetailRequest> sectionDetails) {
        if (sectionDetails == null) {
            return List.of();
        }
        
        return sectionDetails.stream()
            .filter(sd -> sd.getSkill() == skill)
            .findFirst()
            .map(SectionDetailRequest::getPartNumbers)
            .orElse(List.of());
    }
    
    private String determinePracticeType(int selectedCount, int totalCount, 
                                         StartPracticeRequest request) {
        if (selectedCount == totalCount
            && (request.getSectionDetails() == null || request.getSectionDetails().isEmpty())) {
            return "FULL_TEST";
        } else if (selectedCount == 1) {
            return "SINGLE_SECTION";
        } else {
            return "PARTIAL_SECTIONS";
        }
    }
    
    private SectionResultResponse processSectionAnswers(VstepSectionHistory sectionHistory,
                                                        SectionAnswerRequest sectionAnswer,
                                                        LocalDateTime submitTime) {
        EVstepSkill skill = sectionHistory.getSection().getSkill();
        List<PartResultResponse> partResults = new ArrayList<>();
        
        int totalCorrect = 0;
        int totalQuestions = 0;
        
        for (PartAnswerRequest partAnswer : sectionAnswer.getParts()) {
            PartResultResponse partResult;
            
            if (skill == EVstepSkill.L || skill == EVstepSkill.R) {
                // Multiple choice - can score immediately
                partResult = scoreMultipleChoicePart(
                    sectionHistory, partAnswer, skill
                );
                totalCorrect += partResult.getCorrectAnswers();
                totalQuestions += partResult.getTotalQuestions();
            } else {
                // Writing/Speaking - save for AI scoring
                partResult = saveFreeTextPart(
                    sectionHistory, partAnswer, skill
                );
            }
            
            partResults.add(partResult);
        }
        
        // Calculate section score
        BigDecimal sectionScore = null;
        if (skill == EVstepSkill.L || skill == EVstepSkill.R) {
            double accuracy = totalQuestions > 0 
                ? (double) totalCorrect / totalQuestions * 10 
                : 0;
            sectionScore = BigDecimal.valueOf(accuracy)
                .setScale(2, RoundingMode.HALF_UP);
        }
        
        // Update section history
        sectionHistory.setEndTime(submitTime);
        sectionHistory.setScore(sectionScore);
        sectionHistory.setStatus(
            sectionScore != null ? ETestStatus.COMPLETED : ETestStatus.IN_PROGRESS
        );
        sectionHistoryRepository.save(sectionHistory);
        
        return SectionResultResponse.builder()
            .sectionHistoryId(sectionHistory.getId())
            .sectionId(sectionHistory.getSection().getId())
            .skill(skill.name())
            .score(sectionScore)
            .totalQuestions(totalQuestions)
            .correctAnswers(totalCorrect)
            .status(sectionHistory.getStatus().name())
            .parts(partResults)
            .build();
    }
    
    private PartResultResponse scoreMultipleChoicePart(VstepSectionHistory sectionHistory,
                                                       PartAnswerRequest partAnswer,
                                                       EVstepSkill skill) {
        Map<Integer, String> userAnswers = partAnswer.getMcqAnswers();
        if (userAnswers == null || userAnswers.isEmpty()) {
            throw new IllegalArgumentException("No answers provided for part " + partAnswer.getPartNumber());
        }
        
        Long partId = partAnswer.getPartId();
        if (partId == null) {
            throw new IllegalArgumentException("Part ID is required");
        }
        
        // Fetch questions by partId directly (much simpler!)
        List<MultipleChoiceQuestion> questions = mcqRepository.findAll().stream()
            .filter(q -> q.getPartId() != null && q.getPartId().equals(partId))
            .toList();
        
        if (questions.isEmpty()) {
            log.warn("No questions found for part ID {}", partId);
        }
        
        // Score answers
        int correct = 0;
        int total = userAnswers.size();
        
        for (MultipleChoiceQuestion question : questions) {
            String userAnswer = userAnswers.get(question.getQuestionNumber());
            if (userAnswer != null && userAnswer.equalsIgnoreCase(question.getCorrectAnswer().name())) {
                correct++;
            }
        }
        
        // Save user's answers as JSON
        String answersJson;
        try {
            answersJson = objectMapper.writeValueAsString(userAnswers);
        } catch (JsonProcessingException e) {
            answersJson = userAnswers.toString();
        }
        
        // Calculate score (0-10 scale)
        BigDecimal score = total > 0 
            ? BigDecimal.valueOf((double) correct / total * 10).setScale(2, RoundingMode.HALF_UP)
            : BigDecimal.ZERO;
        
        UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
            .sectionHistory(sectionHistory)
            .partId(partId)  // Save partId
            .answer(answersJson)
            .score(score)
            .type(skill)
            .build();
        
        partAnswerEntity = partAnswerRepository.save(partAnswerEntity);
        
        return PartResultResponse.builder()
            .partAnswerId(partAnswerEntity.getId())
            .partNumber(partAnswer.getPartNumber())
            .score(score)
            .correctAnswers(correct)
            .totalQuestions(total)
            .build();
    }
    
    private PartResultResponse saveFreeTextPart(VstepSectionHistory sectionHistory,
                                                PartAnswerRequest partAnswer,
                                                EVstepSkill skill) {
        Long partId = partAnswer.getPartId();
        if (partId == null) {
            throw new IllegalArgumentException("Part ID is required");
        }
        
        // Save answer for later AI scoring
        UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
            .sectionHistory(sectionHistory)
            .partId(partId)  // Save partId
            .answer(partAnswer.getFreeTextAnswer())
            .type(skill)
            .build();
        
        partAnswerEntity = partAnswerRepository.save(partAnswerEntity);
        
        // TODO: Call AI API to score Writing/Speaking answers
        // For now, return sample score for demonstration
        // In production, this should call external AI service
        BigDecimal sampleScore = BigDecimal.valueOf(7.5);  // Sample score
        String sampleReview = "AI review will be available soon. This is a placeholder.";
        
        // Update with sample data
        partAnswerEntity.setScore(sampleScore);
        partAnswerEntity.setReview(sampleReview);
        partAnswerRepository.save(partAnswerEntity);
        
        return PartResultResponse.builder()
            .partAnswerId(partAnswerEntity.getId())
            .partNumber(partAnswer.getPartNumber())
            .score(sampleScore)  // Sample score - will be replaced by AI
            .build();
    }
    
    private List<Object> buildDetailedSectionResults(List<VstepSectionHistory> sectionHistories,
                                                     Boolean includeReview,
                                                     Boolean includeAnswers,
                                                     Boolean includeExplanations) {
        return sectionHistories.stream()
            .map(h -> {
                Map<String, Object> sectionResult = new HashMap<>();
                sectionResult.put("sectionHistoryId", h.getId());
                sectionResult.put("skill", h.getSection().getSkill().name());
                sectionResult.put("score", h.getScore());
                
                if (includeReview != null && includeReview) {
                    sectionResult.put("review", h.getReview());
                }
                
                if (includeAnswers != null && includeAnswers) {
                    // Get part answers and map to clean DTOs
                    List<UserVstepPartAnswer> partAnswers = 
                        partAnswerRepository.findBySectionHistoryId(h.getId());
                    
                    // Map to clean DTO to avoid circular references
                    List<Map<String, Object>> partDtos = partAnswers.stream()
                        .map(pa -> {
                            Map<String, Object> partDto = new HashMap<>();
                            partDto.put("id", pa.getId());
                            partDto.put("answer", pa.getAnswer());
                            partDto.put("score", pa.getScore());
                            partDto.put("type", pa.getType().name());
                            partDto.put("partId", pa.getPartId());
                            
                            if (includeReview != null && includeReview) {
                                partDto.put("review", pa.getReview());
                            }
                            
                            return partDto;
                        })
                        .collect(Collectors.toList());
                    
                    sectionResult.put("parts", partDtos);
                }
                
                return sectionResult;
            })
            .collect(Collectors.toList());
    }
}
