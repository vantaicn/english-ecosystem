package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.dto.vstep.practice.PartAnswerRequest;
import com.us.aivstep.dto.vstep.practice.PartResultResponse;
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
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepSectionHistory;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.FullVstepTestHistoryRepository;
import com.us.aivstep.repository.MultipleChoiceQuestionRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.repository.UserVstepPartAnswerRepository;
import com.us.aivstep.repository.VstepSectionHistoryRepository;
import com.us.aivstep.repository.VstepSectionRepository;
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
    private final ObjectMapper objectMapper;
    
    @Override
    @Transactional
    public StartPracticeResponse startPractice(StartPracticeRequest request, Long userId) {
        // Validate user
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Validate test
        Test test = testRepository.findById(request.getTestId())
            .orElseThrow(() -> new ResourceNotFoundException("Test not found"));
        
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
        
        // Create section histories
        List<PracticeSectionSummary> sectionSummaries = new ArrayList<>();
        int totalDuration = 0;
        
        for (VstepSection section : selectedSections) {
            // Create section history
            VstepSectionHistory sectionHistory = VstepSectionHistory.builder()
                .user(user)
                .section(section)
                .fullTestHistory(fullHistory)
                .startTime(LocalDateTime.now())
                .status(ETestStatus.IN_PROGRESS)
                .build();
            
            sectionHistoryRepository.save(sectionHistory);
            
            // Get selected parts for this section
            List<Integer> selectedParts = getSelectedPartsForSection(
                section.getSkill(), request.getSectionDetails()
            );
            
            // Count total questions for selected parts
            int totalQuestions = countQuestionsForParts(section.getId(), selectedParts);
            
            // Build summary
            PracticeSectionSummary summary = PracticeSectionSummary.builder()
                .sectionId(section.getId())
                .skill(section.getSkill().name())
                .name(section.getName())
                .durationMinutes(section.getDurationMinutes())
                .totalParts(getTotalPartsCount(section))
                .selectedParts(selectedParts.isEmpty() ? getAllPartNumbers(section) : selectedParts)
                .totalQuestions(totalQuestions)
                .build();
            
            sectionSummaries.add(summary);
            totalDuration += section.getDurationMinutes();
        }
        
        // Determine practice type
        String practiceType = determinePracticeType(selectedSections.size(), allSections.size(), request);
        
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
    public Object getPracticeContent(Long historyId, EVstepSkill skill, Integer partNumber) {
        // Find session
        FullVstepTestHistory fullHistory = fullTestHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        // Check if session is still active
        if (fullHistory.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Practice session is not active");
        }
        
        // Get section histories for this session
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(fullHistory.getId());
        
        // Filter by skill if provided
        if (skill != null) {
            sectionHistories = sectionHistories.stream()
                .filter(h -> h.getSection().getSkill() == skill)
                .collect(Collectors.toList());
        }
        
        // Build content response (simplified - would need to fetch parts and questions)
        Map<String, Object> content = new HashMap<>();
        content.put("historyId", historyId);
        content.put("sections", buildSectionContent(sectionHistories, partNumber));
        
        return content;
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
        
        // Get section histories
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(fullHistory.getId());
        
        // Process each section's answers
        List<SectionResultResponse> sectionResults = new ArrayList<>();
        BigDecimal totalScore = BigDecimal.ZERO;
        int scoredSectionsCount = 0;
        boolean hasUnscored = false;
        
        for (SectionAnswerRequest sectionAnswer : request.getSections()) {
            VstepSectionHistory sectionHistory = sectionHistories.stream()
                .filter(h -> h.getSection().getId().equals(sectionAnswer.getSectionId()))
                .findFirst()
                .orElseThrow(() -> new ResourceNotFoundException("Section history not found"));
            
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
        
        com.us.aivstep.dto.vstep.practice.PracticeHistoryResponse.PaginationInfo pagination =
            com.us.aivstep.dto.vstep.practice.PracticeHistoryResponse.PaginationInfo.builder()
            .currentPage(page)
            .pageSize(size)
            .totalItems(historyPage.getTotalElements())
            .totalPages(historyPage.getTotalPages())
            .build();
        
        com.us.aivstep.dto.vstep.practice.PracticeHistoryResponse response = 
            com.us.aivstep.dto.vstep.practice.PracticeHistoryResponse.builder()
            .items(items)
            .pagination(pagination)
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
    
    private int countQuestionsForParts(Long sectionId, List<Integer> partNumbers) {
        // This would need actual implementation based on part type
        // For now, return a placeholder
        return partNumbers.isEmpty() ? 40 : partNumbers.size() * 10;
    }
    
    private int getTotalPartsCount(VstepSection section) {
        // This would need actual implementation
        return switch (section.getSkill()) {
            case L, R -> 3;
            case W, S -> 2;
        };
    }
    
    private List<Integer> getAllPartNumbers(VstepSection section) {
        int totalParts = getTotalPartsCount(section);
        List<Integer> parts = new ArrayList<>();
        for (int i = 1; i <= totalParts; i++) {
            parts.add(i);
        }
        return parts;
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
    
    private List<Object> buildSectionContent(List<VstepSectionHistory> sectionHistories, 
                                             Integer partNumber) {
        // Simplified implementation - would need to fetch actual parts and questions
        return sectionHistories.stream()
            .map(h -> {
                Map<String, Object> sectionContent = new HashMap<>();
                sectionContent.put("sectionId", h.getSection().getId());
                sectionContent.put("skill", h.getSection().getSkill().name());
                sectionContent.put("name", h.getSection().getName());
                // Add parts content here
                return sectionContent;
            })
            .collect(Collectors.toList());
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
        Map<Integer, String> userAnswers = partAnswer.getAnswers();
        if (userAnswers == null || userAnswers.isEmpty()) {
            throw new IllegalArgumentException("No answers provided for part " + partAnswer.getPartNumber());
        }
        
        // Get section ID to find correct part
        Long sectionId = sectionHistory.getSection().getId();
        
        // Fetch all questions for this part from database
        // We need to find questions by part number and section
        List<MultipleChoiceQuestion> questions = mcqRepository.findAll().stream()
            .filter(q -> {
                if (skill == EVstepSkill.L && q.getListeningPart() != null) {
                    return q.getListeningPart().getSection().getId().equals(sectionId)
                        && q.getListeningPart().getPartNumber().equals(String.valueOf(partAnswer.getPartNumber()));
                } else if (skill == EVstepSkill.R && q.getReadingPart() != null) {
                    return q.getReadingPart().getSection().getId().equals(sectionId)
                        && q.getReadingPart().getPartNumber().equals(String.valueOf(partAnswer.getPartNumber()));
                }
                return false;
            })
            .toList();
        
        if (questions.isEmpty()) {
            log.warn("No questions found for section {} part {}", sectionId, partAnswer.getPartNumber());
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
            .partHistory(sectionHistory)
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
        // Save answer for later AI scoring
        UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
            .partHistory(sectionHistory)
            .answer(partAnswer.getAnswer())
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
        // Simplified implementation
        return sectionHistories.stream()
            .map(h -> {
                Map<String, Object> sectionResult = new HashMap<>();
                sectionResult.put("sectionHistoryId", h.getId());
                sectionResult.put("skill", h.getSection().getSkill().name());
                sectionResult.put("score", h.getScore());
                
                if (includeReview != null && includeReview) {
                    sectionResult.put("review", h.getReview());
                }
                
                // Get part answers
                List<UserVstepPartAnswer> partAnswers = 
                    partAnswerRepository.findByPartHistoryId(h.getId());
                
                sectionResult.put("parts", partAnswers);
                
                return sectionResult;
            })
            .collect(Collectors.toList());
    }
}
