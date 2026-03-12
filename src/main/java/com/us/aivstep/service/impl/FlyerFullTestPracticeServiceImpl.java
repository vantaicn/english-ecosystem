package com.us.aivstep.service.impl;

import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestHistoryResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestResultResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestStatusResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.StartFlyerFullTestPracticeRequest;
import com.us.aivstep.dto.flyer.fulltestpractice.StartFlyerFullTestPracticeResponse;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.entity.FlyerSectionHistory;
import com.us.aivstep.entity.FullFlyerTestHistory;
import com.us.aivstep.entity.Test;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.enums.vstep.ETestLabel;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.FlyerSectionHistoryRepository;
import com.us.aivstep.repository.FlyerSectionRepository;
import com.us.aivstep.repository.FullFlyerTestHistoryRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.FlyerFullTestPracticeService;
import java.time.LocalDateTime;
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
 * Implementation of FlyerFullTestPracticeService.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class FlyerFullTestPracticeServiceImpl implements FlyerFullTestPracticeService {

    private final TestRepository testRepository;
    private final FlyerSectionRepository sectionRepository;
    private final FullFlyerTestHistoryRepository fullTestHistoryRepository;
    private final FlyerSectionHistoryRepository sectionHistoryRepository;
    private final UserRepository userRepository;

    @Override
    @Transactional
    public StartFlyerFullTestPracticeResponse startFullTest(
            StartFlyerFullTestPracticeRequest request, Long userId) {
        
        log.info("Starting Flyer full test: testId={}, userId={}", request.getTestId(), userId);
        
        // Validate user
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Validate test
        Test test = testRepository.findById(request.getTestId())
            .orElseThrow(() -> new ResourceNotFoundException("Test not found"));
        
        // Verify it's a Flyer test
        if (test.getTestLabel() != ETestLabel.FLYER) {
            throw new IllegalArgumentException("Test is not a Flyer test");
        }
        
        // Increment test attempt count
        test.setAttemptCount((test.getAttemptCount() == null ? 0 : test.getAttemptCount()) + 1);
        testRepository.save(test);
        log.info("Incremented attempt count for test {} to {}", test.getId(), test.getAttemptCount());
        
        // Create full test history
        FullFlyerTestHistory fullTestHistory = FullFlyerTestHistory.builder()
            .user(user)
            .test(test)
            .startTime(LocalDateTime.now())
            .status(ETestStatus.IN_PROGRESS)
            .build();
        
        fullTestHistory = fullTestHistoryRepository.save(fullTestHistory);
        
        // Get sections for this test
        List<FlyerSection> sections = sectionRepository.findByTestId(test.getId());
        
        List<StartFlyerFullTestPracticeResponse.SectionInfo> sectionInfos = sections.stream()
            .map(s -> StartFlyerFullTestPracticeResponse.SectionInfo.builder()
                .sectionId(s.getId())
                .sectionName(s.getName())
                .skill(s.getSkill())
                .durationMinutes(s.getDurationMinutes())
                .partCount(s.getPartCount())
                .build())
            .collect(Collectors.toList());
        
        log.info("Created Flyer full test history: id={}", fullTestHistory.getId());
        
        return StartFlyerFullTestPracticeResponse.builder()
            .fullTestHistoryId(fullTestHistory.getId())
            .testId(test.getId())
            .testName(test.getName())
            .startTime(fullTestHistory.getStartTime())
            .status(fullTestHistory.getStatus().name())
            .sections(sectionInfos)
            .build();
    }

    @Override
    @Transactional(readOnly = true)
    public FlyerFullTestResultResponse getFullTestResult(Long fullTestHistoryId, Long userId) {
        FullFlyerTestHistory fullTest = fullTestHistoryRepository.findById(fullTestHistoryId)
            .orElseThrow(() -> new ResourceNotFoundException("Full test history not found"));
        
        if (!fullTest.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to view this result");
        }
        
        // Get section histories
        List<FlyerSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(fullTestHistoryId);
        
        Map<EFlyerSkill, FlyerFullTestResultResponse.SectionResult> sectionResults = new HashMap<>();
        
        for (FlyerSectionHistory sh : sectionHistories) {
            FlyerSection section = sh.getSection();
            
            sectionResults.put(section.getSkill(), 
                FlyerFullTestResultResponse.SectionResult.builder()
                    .sectionHistoryId(sh.getId())
                    .sectionId(section.getId())
                    .sectionName(section.getName())
                    .skill(section.getSkill())
                    .score(sh.getScore() != null ? sh.getScore().doubleValue() : null)
                    .status(sh.getStatus().name())
                    .completedAt(sh.getEndTime())
                    .build());
        }
        
        return FlyerFullTestResultResponse.builder()
            .fullTestHistoryId(fullTest.getId())
            .testId(fullTest.getTest().getId())
            .testName(fullTest.getTest().getName())
            .startTime(fullTest.getStartTime())
            .endTime(fullTest.getEndTime())
            .overallScore(fullTest.getScore() != null ? fullTest.getScore().doubleValue() : null)
            .status(fullTest.getStatus().name())
            .review(fullTest.getReview())
            .sectionResults(sectionResults)
            .build();
    }

    @Override
    @Transactional(readOnly = true)
    public FlyerFullTestStatusResponse getFullTestStatus(Long fullTestHistoryId, Long userId) {
        FullFlyerTestHistory fullTest = fullTestHistoryRepository.findById(fullTestHistoryId)
            .orElseThrow(() -> new ResourceNotFoundException("Full test history not found"));
        
        if (!fullTest.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to view this status");
        }
        
        // Get all sections for this test
        List<FlyerSection> allSections = sectionRepository.findByTestId(fullTest.getTest().getId());
        
        // Get completed section histories
        List<FlyerSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryId(fullTestHistoryId);
        
        Map<Long, FlyerSectionHistory> historyBySectionId = sectionHistories.stream()
            .collect(Collectors.toMap(
                sh -> sh.getSection().getId(), 
                sh -> sh, 
                (a, b) -> b));
        
        Map<EFlyerSkill, FlyerFullTestStatusResponse.SectionStatus> sectionStatuses = new HashMap<>();
        int completedCount = 0;
        
        for (FlyerSection section : allSections) {
            FlyerSectionHistory history = historyBySectionId.get(section.getId());
            
            String status = "NOT_STARTED";
            Long historyId = null;
            Double score = null;
            
            if (history != null) {
                status = history.getStatus().name();
                historyId = history.getId();
                score = history.getScore() != null ? history.getScore().doubleValue() : null;
                
                if (history.getStatus() == ETestStatus.COMPLETED) {
                    completedCount++;
                }
            }
            
            sectionStatuses.put(section.getSkill(), 
                FlyerFullTestStatusResponse.SectionStatus.builder()
                    .sectionId(section.getId())
                    .sectionName(section.getName())
                    .skill(section.getSkill())
                    .status(status)
                    .sectionHistoryId(historyId)
                    .score(score)
                    .build());
        }
        
        double progress = allSections.isEmpty() ? 0 : 
            (completedCount * 100.0) / allSections.size();
        
        return FlyerFullTestStatusResponse.builder()
            .fullTestHistoryId(fullTest.getId())
            .testId(fullTest.getTest().getId())
            .testName(fullTest.getTest().getName())
            .startTime(fullTest.getStartTime())
            .status(fullTest.getStatus().name())
            .completedSections(completedCount)
            .totalSections(allSections.size())
            .progressPercentage(progress)
            .sectionStatuses(sectionStatuses)
            .build();
    }

    @Override
    @Transactional
    public void cancelFullTest(Long fullTestHistoryId, Long userId) {
        FullFlyerTestHistory fullTest = fullTestHistoryRepository.findById(fullTestHistoryId)
            .orElseThrow(() -> new ResourceNotFoundException("Full test history not found"));
        
        if (!fullTest.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to cancel this test");
        }
        
        if (fullTest.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Only in-progress tests can be cancelled");
        }
        
        // Cancel all in-progress section histories
        List<FlyerSectionHistory> sectionHistories = 
            sectionHistoryRepository.findByFullTestHistoryIdAndStatus(
                fullTestHistoryId, ETestStatus.IN_PROGRESS);
        
        for (FlyerSectionHistory sh : sectionHistories) {
            sh.setStatus(ETestStatus.CANCELLED);
            sh.setEndTime(LocalDateTime.now());
            sectionHistoryRepository.save(sh);
        }
        
        // Cancel full test
        fullTest.setStatus(ETestStatus.CANCELLED);
        fullTest.setEndTime(LocalDateTime.now());
        fullTestHistoryRepository.save(fullTest);
        
        log.info("Cancelled Flyer full test: id={}", fullTestHistoryId);
    }

    @Override
    @Transactional(readOnly = true)
    public FlyerFullTestHistoryResponse getFullTestHistory(Long userId, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<FullFlyerTestHistory> historyPage = 
            fullTestHistoryRepository.findByUserIdOrderByStartTimeDesc(userId, pageable);
        
        List<FlyerFullTestHistoryResponse.HistoryItem> items = historyPage.getContent().stream()
            .map(this::mapToHistoryItem)
            .collect(Collectors.toList());
        
        return FlyerFullTestHistoryResponse.builder()
            .items(items)
            .currentPage(page)
            .totalPages(historyPage.getTotalPages())
            .totalItems(historyPage.getTotalElements())
            .hasNext(historyPage.hasNext())
            .hasPrevious(historyPage.hasPrevious())
            .build();
    }

    private FlyerFullTestHistoryResponse.HistoryItem mapToHistoryItem(FullFlyerTestHistory history) {
        // Count completed sections
        long completedSections = sectionHistoryRepository.countByFullTestHistoryIdAndStatus(
            history.getId(), ETestStatus.COMPLETED);
        
        // Get total sections
        long totalSections = sectionRepository.countByTestId(history.getTest().getId());
        
        return FlyerFullTestHistoryResponse.HistoryItem.builder()
            .fullTestHistoryId(history.getId())
            .testId(history.getTest().getId())
            .testName(history.getTest().getName())
            .startTime(history.getStartTime())
            .endTime(history.getEndTime())
            .score(history.getScore() != null ? history.getScore().doubleValue() : null)
            .status(history.getStatus().name())
            .completedSections((int) completedSections)
            .totalSections((int) totalSections)
            .build();
    }
}
