package com.us.aivstep.service.impl;

import com.us.aivstep.dto.vstep.fulltestpractice.FullTestHistoryResponse;
import com.us.aivstep.dto.vstep.fulltestpractice.FullTestResultResponse;
import com.us.aivstep.dto.vstep.fulltestpractice.FullTestStatusResponse;
import com.us.aivstep.dto.vstep.fulltestpractice.StartFullTestPracticeRequest;
import com.us.aivstep.dto.vstep.fulltestpractice.StartFullTestPracticeResponse;
import com.us.aivstep.entity.FullVstepTestHistory;
import com.us.aivstep.entity.Test;
import com.us.aivstep.entity.User;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepSectionHistory;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.FullVstepTestHistoryRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.repository.VstepSectionHistoryRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.service.VstepFullTestPracticeService;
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
 * Implementation of VstepFullTestPracticeService.
 * Handles full VSTEP test practice operations.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class VstepFullTestPracticeServiceImpl implements VstepFullTestPracticeService {
    
    private final TestRepository testRepository;
    private final UserRepository userRepository;
    private final FullVstepTestHistoryRepository fullTestHistoryRepository;
    private final VstepSectionRepository sectionRepository;
    private final VstepSectionHistoryRepository sectionHistoryRepository;
    
    @Override
    @Transactional
    public StartFullTestPracticeResponse startFullTest(
            StartFullTestPracticeRequest request, Long userId) {
        
        log.info("Starting full test practice for user {} with test {}", userId, request.getTestId());
        
        // 1. Validate user
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found with ID: " + userId));
        
        // 2. Validate test
        Test test = testRepository.findById(request.getTestId())
            .orElseThrow(() -> new ResourceNotFoundException("Test not found with ID: " + request.getTestId()));
        
        // 3. Increment test attempt count
        test.setAttemptCount((test.getAttemptCount() == null ? 0 : test.getAttemptCount()) + 1);
        testRepository.save(test);
        log.info("Incremented attempt count for test {} to {}", test.getId(), test.getAttemptCount());
        
        // 4. Create FullVstepTestHistory with IN_PROGRESS status
        // NOTE: We do NOT create section histories here - those will be created when user starts each section
        FullVstepTestHistory fullTestHistory = FullVstepTestHistory.builder()
            .user(user)
            .test(test)
            .startTime(LocalDateTime.now())
            .status(ETestStatus.IN_PROGRESS)
            .build();
        
        fullTestHistory = fullTestHistoryRepository.save(fullTestHistory);
        
        log.info("Created full test history with ID: {}", fullTestHistory.getId());
        
        // 4. Get all sections of this test
        List<VstepSection> sections = sectionRepository.findByTestId(test.getId());
        
        if (sections.isEmpty()) {
            throw new IllegalStateException("Test has no sections configured");
        }
        
        // 5. Build section info list (ordered by skill: L -> R -> W -> S)
        List<StartFullTestPracticeResponse.SectionInfo> sectionInfoList = new ArrayList<>();
        int totalDuration = 0;
        int order = 1;
        
        // Sort sections by skill order
        Map<EVstepSkill, VstepSection> sectionBySkill = sections.stream()
            .collect(Collectors.toMap(VstepSection::getSkill, s -> s));
        
        // Standard VSTEP test order: Listening -> Reading -> Writing -> Speaking
        EVstepSkill[] skillOrder = {EVstepSkill.L, EVstepSkill.R, EVstepSkill.W, EVstepSkill.S};
        
        for (EVstepSkill skill : skillOrder) {
            VstepSection section = sectionBySkill.get(skill);
            if (section != null) {
                sectionInfoList.add(StartFullTestPracticeResponse.SectionInfo.builder()
                    .sectionId(section.getId())
                    .sectionName(section.getName())
                    .skill(section.getSkill())
                    .durationMinutes(section.getDurationMinutes())
                    .order(order++)
                    .build());
                
                totalDuration += section.getDurationMinutes();
            }
        }
        
        log.info("Full test started: {} sections, total duration: {} minutes", 
            sectionInfoList.size(), totalDuration);
        
        return StartFullTestPracticeResponse.builder()
            .fullTestHistoryId(fullTestHistory.getId())
            .testId(test.getId())
            .testName(test.getName())
            .startTime(fullTestHistory.getStartTime())
            .status(ETestStatus.IN_PROGRESS)
            .sections(sectionInfoList)
            .estimatedDurationMinutes(totalDuration)
            .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public FullTestResultResponse getFullTestResult(Long fullTestHistoryId, Long userId) {
        
        log.info("Getting full test result for history {} and user {}", fullTestHistoryId, userId);
        
        // 1. Find and validate full test history
        FullVstepTestHistory fullTestHistory = fullTestHistoryRepository.findByIdAndUserId(
                fullTestHistoryId, userId)
            .orElseThrow(() -> new ResourceNotFoundException(
                "Full test history not found or does not belong to this user"));
        
        // 2. Get all section histories for this full test
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryIdOrderByStartTimeAsc(fullTestHistoryId);
        
        // 3. Build section results map
        Map<EVstepSkill, FullTestResultResponse.SectionResult> sectionResults = new HashMap<>();
        
        for (VstepSectionHistory sectionHistory : sectionHistories) {
            VstepSection section = sectionHistory.getSection();
            
            sectionResults.put(section.getSkill(), FullTestResultResponse.SectionResult.builder()
                .sectionHistoryId(sectionHistory.getId())
                .sectionId(section.getId())
                .sectionName(section.getName())
                .skill(section.getSkill())
                .score(sectionHistory.getScore())
                .status(sectionHistory.getStatus())
                .startTime(sectionHistory.getStartTime())
                .endTime(sectionHistory.getEndTime())
                .review(sectionHistory.getReview())
                .build());
        }
        
        // 4. Calculate overall score (average of completed sections)
        BigDecimal overallScore = calculateOverallScore(sectionHistories);
        
        // 5. Generate recommendation based on score
        String recommendation = generateRecommendation(overallScore, sectionResults);
        
        // 6. Calculate total duration
        Long durationSeconds = null;
        if (fullTestHistory.getStartTime() != null && fullTestHistory.getEndTime() != null) {
            durationSeconds = Duration.between(
                fullTestHistory.getStartTime(), 
                fullTestHistory.getEndTime()
            ).getSeconds();
        }
        
        log.info("Full test result retrieved: overall score = {}, {} sections completed", 
            overallScore, sectionHistories.size());
        
        return FullTestResultResponse.builder()
            .fullTestHistoryId(fullTestHistoryId)
            .testId(fullTestHistory.getTest().getId())
            .testName(fullTestHistory.getTest().getName())
            .startTime(fullTestHistory.getStartTime())
            .endTime(fullTestHistory.getEndTime())
            .status(fullTestHistory.getStatus())
            .overallScore(overallScore)
            .sectionResults(sectionResults)
            .recommendation(recommendation)
            .durationSeconds(durationSeconds)
            .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public FullTestStatusResponse getFullTestStatus(Long fullTestHistoryId, Long userId) {
        
        log.info("Getting full test status for history {} and user {}", fullTestHistoryId, userId);
        
        // 1. Find and validate full test history
        FullVstepTestHistory fullTestHistory = fullTestHistoryRepository.findByIdAndUserId(
                fullTestHistoryId, userId)
            .orElseThrow(() -> new ResourceNotFoundException(
                "Full test history not found or does not belong to this user"));
        
        // 2. Get all sections of this test
        List<VstepSection> allSections = sectionRepository.findByTestId(fullTestHistory.getTest().getId());
        
        // 3. Get section histories for this full test
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryIdOrderByStartTimeAsc(fullTestHistoryId);
        
        // Create map for quick lookup
        Map<Long, VstepSectionHistory> historyBySectionId = sectionHistories.stream()
            .collect(Collectors.toMap(
                sh -> sh.getSection().getId(),
                sh -> sh
            ));
        
        // 4. Build progress list for each section
        List<FullTestStatusResponse.SectionProgress> progressList = new ArrayList<>();
        
        // Sort sections by skill order
        EVstepSkill[] skillOrder = {EVstepSkill.L, EVstepSkill.R, EVstepSkill.W, EVstepSkill.S};
        Map<EVstepSkill, VstepSection> sectionBySkill = allSections.stream()
            .collect(Collectors.toMap(VstepSection::getSkill, s -> s));
        
        for (EVstepSkill skill : skillOrder) {
            VstepSection section = sectionBySkill.get(skill);
            if (section != null) {
                VstepSectionHistory history = historyBySectionId.get(section.getId());
                
                progressList.add(FullTestStatusResponse.SectionProgress.builder()
                    .sectionId(section.getId())
                    .sectionName(section.getName())
                    .skill(section.getSkill())
                    .sectionHistoryId(history != null ? history.getId() : null)
                    .status(history != null ? history.getStatus() : null)
                    .score(history != null ? history.getScore() : null)
                    .startTime(history != null ? history.getStartTime() : null)
                    .endTime(history != null ? history.getEndTime() : null)
                    .build());
            }
        }
        
        // 5. Count completed sections
        long completedCount = sectionHistories.stream()
            .filter(sh -> sh.getStatus() == ETestStatus.COMPLETED)
            .count();
        
        log.info("Full test status: {}/{} sections completed", completedCount, allSections.size());
        
        return FullTestStatusResponse.builder()
            .fullTestHistoryId(fullTestHistoryId)
            .testId(fullTestHistory.getTest().getId())
            .testName(fullTestHistory.getTest().getName())
            .status(fullTestHistory.getStatus())
            .startTime(fullTestHistory.getStartTime())
            .completedSections((int) completedCount)
            .totalSections(allSections.size())
            .sectionProgresses(progressList)
            .build();
    }
    
    @Override
    @Transactional
    public void cancelFullTest(Long fullTestHistoryId, Long userId) {
        
        log.info("Cancelling full test {} for user {}", fullTestHistoryId, userId);
        
        // 1. Find and validate full test history
        FullVstepTestHistory fullTestHistory = fullTestHistoryRepository.findByIdAndUserId(
                fullTestHistoryId, userId)
            .orElseThrow(() -> new ResourceNotFoundException(
                "Full test history not found or does not belong to this user"));
        
        // 2. Validate that test is in progress
        if (fullTestHistory.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Cannot cancel a test that is not in progress");
        }
        
        // 3. Update full test history status
        fullTestHistory.setStatus(ETestStatus.CANCELLED);
        fullTestHistory.setEndTime(LocalDateTime.now());
        fullTestHistoryRepository.save(fullTestHistory);
        
        // 4. Cancel all associated section histories that are still IN_PROGRESS
        List<VstepSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(fullTestHistoryId);
        
        LocalDateTime cancelTime = LocalDateTime.now();
        int cancelledSections = 0;
        
        for (VstepSectionHistory sectionHistory : sectionHistories) {
            if (sectionHistory.getStatus() == ETestStatus.IN_PROGRESS) {
                sectionHistory.setStatus(ETestStatus.CANCELLED);
                sectionHistory.setEndTime(cancelTime);
                cancelledSections++;
            }
        }
        
        if (cancelledSections > 0) {
            sectionHistoryRepository.saveAll(sectionHistories);
        }
        
        log.info("Cancelled full test {}: {} section histories updated", 
            fullTestHistoryId, cancelledSections);
    }
    
    @Override
    @Transactional(readOnly = true)
    public FullTestHistoryResponse getFullTestHistory(Long userId, int page, int size) {
        
        log.info("Getting full test history for user {}, page {}, size {}", userId, page, size);
        
        // 1. Validate user exists
        if (!userRepository.existsById(userId)) {
            throw new ResourceNotFoundException("User not found with ID: " + userId);
        }
        
        // 2. Get paginated history
        Pageable pageable = PageRequest.of(page, size);
        Page<FullVstepTestHistory> historyPage = 
            fullTestHistoryRepository.findByUserIdOrderByStartTimeDesc(userId, pageable);
        
        // 3. Map to DTO
        List<FullTestHistoryResponse.FullTestHistoryItem> items = historyPage.getContent().stream()
            .map(this::mapToHistoryItem)
            .collect(Collectors.toList());
        
        return FullTestHistoryResponse.builder()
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
     * Map FullVstepTestHistory to HistoryItem DTO.
     */
    private FullTestHistoryResponse.FullTestHistoryItem mapToHistoryItem(
            FullVstepTestHistory history) {
        
        // Calculate duration
        Long durationSeconds = null;
        if (history.getStartTime() != null && history.getEndTime() != null) {
            durationSeconds = Duration.between(
                history.getStartTime(), 
                history.getEndTime()
            ).getSeconds();
        }
        
        // Count completed sections
        long completedSections = sectionHistoryRepository.countByFullTestHistoryIdAndStatus(
            history.getId(), ETestStatus.COMPLETED);
        
        // Count total sections
        List<VstepSection> allSections = sectionRepository.findByTestId(history.getTest().getId());
        
        return FullTestHistoryResponse.FullTestHistoryItem.builder()
            .fullTestHistoryId(history.getId())
            .testId(history.getTest().getId())
            .testName(history.getTest().getName())
            .startTime(history.getStartTime())
            .endTime(history.getEndTime())
            .durationSeconds(durationSeconds)
            .status(history.getStatus())
            .overallScore(history.getScore())
            .completedSections((int) completedSections)
            .totalSections(allSections.size())
            .build();
    }
    
    /**
     * Calculate overall score from section histories.
     * Returns average of all COMPLETED sections with scores.
     */
    private BigDecimal calculateOverallScore(List<VstepSectionHistory> sectionHistories) {
        List<BigDecimal> scores = sectionHistories.stream()
            .filter(sh -> sh.getStatus() == ETestStatus.COMPLETED)
            .filter(sh -> sh.getScore() != null)
            .map(VstepSectionHistory::getScore)
            .collect(Collectors.toList());
        
        if (scores.isEmpty()) {
            return null;
        }
        
        BigDecimal sum = scores.stream()
            .reduce(BigDecimal.ZERO, BigDecimal::add);
        
        return sum.divide(BigDecimal.valueOf(scores.size()), 2, RoundingMode.HALF_UP);
    }
    
    /**
     * Generate recommendation text based on overall score and section results.
     */
    private String generateRecommendation(
            BigDecimal overallScore, 
            Map<EVstepSkill, FullTestResultResponse.SectionResult> sectionResults) {
        
        if (overallScore == null) {
            return "Complete all sections to receive a personalized recommendation.";
        }
        
        double score = overallScore.doubleValue();
        StringBuilder recommendation = new StringBuilder();
        
        // Overall performance assessment
        if (score >= 8.0) {
            recommendation.append("Excellent performance! You demonstrate strong English proficiency ")
                .append("across all skills. ");
        } else if (score >= 6.5) {
            recommendation.append("Good performance! You have a solid foundation in English. ");
        } else if (score >= 5.0) {
            recommendation.append("Fair performance. You have basic English skills but there's room for improvement. ");
        } else {
            recommendation.append("You may need to focus on improving your fundamental English skills. ");
        }
        
        // Identify weak areas
        List<String> weakAreas = new ArrayList<>();
        for (Map.Entry<EVstepSkill, FullTestResultResponse.SectionResult> entry : sectionResults.entrySet()) {
            FullTestResultResponse.SectionResult result = entry.getValue();
            if (result.getScore() != null && result.getScore().doubleValue() < 6.0) {
                weakAreas.add(getSkillName(entry.getKey()));
            }
        }
        
        if (!weakAreas.isEmpty()) {
            recommendation.append("Consider focusing on: ")
                .append(String.join(", ", weakAreas))
                .append(". ");
        }
        
        // General advice
        recommendation.append("Keep practicing regularly to improve your VSTEP score!");
        
        return recommendation.toString();
    }
    
    /**
     * Get human-readable skill name.
     */
    private String getSkillName(EVstepSkill skill) {
        return switch (skill) {
            case L -> "Listening";
            case R -> "Reading";
            case W -> "Writing";
            case S -> "Speaking";
        };
    }
}
