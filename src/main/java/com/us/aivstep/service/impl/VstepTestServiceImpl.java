package com.us.aivstep.service.impl;


import com.us.aivstep.dto.vstep.CreateVstepTestRequest;
import com.us.aivstep.dto.vstep.CreateVstepTestResponse;
import com.us.aivstep.dto.vstep.TestHistorySummary;
import com.us.aivstep.dto.vstep.UpdateVstepTestRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionSummary;
import com.us.aivstep.dto.vstep.VstepTestDetailResponse;
import com.us.aivstep.dto.vstep.VstepTestListResponse;
import com.us.aivstep.dto.vstep.VstepTestOverviewResponse;
import com.us.aivstep.entity.FullVstepTestHistory;
import com.us.aivstep.entity.Test;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.enums.vstep.ETestLabel;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.repository.FullVstepTestHistoryRepository;
import com.us.aivstep.repository.MultipleChoiceQuestionRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.VstepListeningPartRepository;
import com.us.aivstep.repository.VstepReadingPartRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepSpeakingPartRepository;
import com.us.aivstep.repository.VstepWritingPartRepository;
import com.us.aivstep.service.VstepTestService;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of VstepTestService for VSTEP test management operations.
 */
@Service
public class VstepTestServiceImpl implements VstepTestService {

    private final TestRepository testRepository;
    private final VstepSectionRepository vstepSectionRepository;
    private final VstepListeningPartRepository listeningPartRepository;
    private final VstepReadingPartRepository readingPartRepository;
    private final VstepWritingPartRepository writingPartRepository;
    private final VstepSpeakingPartRepository speakingPartRepository;
    private final MultipleChoiceQuestionRepository questionRepository;
    private final FullVstepTestHistoryRepository fullVstepTestHistoryRepository;
    private final com.us.aivstep.repository.VstepSectionHistoryRepository vstepSectionHistoryRepository;

    @Autowired
    public VstepTestServiceImpl(TestRepository testRepository,
                                VstepSectionRepository vstepSectionRepository,
                                VstepListeningPartRepository listeningPartRepository,
                                VstepReadingPartRepository readingPartRepository,
                                VstepWritingPartRepository writingPartRepository,
                                VstepSpeakingPartRepository speakingPartRepository,
                                MultipleChoiceQuestionRepository questionRepository,
                                FullVstepTestHistoryRepository fullVstepTestHistoryRepository,
                                com.us.aivstep.repository.VstepSectionHistoryRepository vstepSectionHistoryRepository) {
        this.testRepository = testRepository;
        this.vstepSectionRepository = vstepSectionRepository;
        this.listeningPartRepository = listeningPartRepository;
        this.readingPartRepository = readingPartRepository;
        this.writingPartRepository = writingPartRepository;
        this.speakingPartRepository = speakingPartRepository;
        this.questionRepository = questionRepository;
        this.fullVstepTestHistoryRepository = fullVstepTestHistoryRepository;
        this.vstepSectionHistoryRepository = vstepSectionHistoryRepository;
    }

    /**
     * Create a new VSTEP test with sections.
     */
    @Override
    @Transactional
    public CreateVstepTestResponse createVstepTest(CreateVstepTestRequest request) {
        // Create test entity
        Test test = Test.builder()
            .name(request.getName())
            .testLabel(ETestLabel.VSTEP)
            .attemptCount(0)
            .build();
        
        Test savedTest = testRepository.save(test);
        
        // Create sections
        List<VstepSection> sections = new ArrayList<>();
        for (VstepSectionRequest sectionRequest : request.getSections()) {
            VstepSection section = VstepSection.builder()
                .skill(sectionRequest.getSkill())
                .durationMinutes(sectionRequest.getDurationMinutes())
                .name(sectionRequest.getName())
                .attemptCount(0)
                .test(savedTest)
                .build();
            
            sections.add(section);
        }
        
        vstepSectionRepository.saveAll(sections);
        
        return CreateVstepTestResponse.builder()
            .id(savedTest.getId())
            .name(savedTest.getName())
            .sectionsCount(sections.size())
            .build();
    }

    /**
     * Get paginated list of VSTEP tests.
     */
    @Override
    @Transactional(readOnly = true)
    public VstepTestListResponse getAllVstepTests(Pageable pageable, Long userId) {
        Page<Test> testPage = testRepository.findByTestLabel(ETestLabel.VSTEP, pageable);
        
        List<VstepTestOverviewResponse> tests = testPage.getContent().stream()
            .map(test -> {
                Long sectionsCount = vstepSectionRepository.countByTestId(test.getId());
                // Check if user has COMPLETED this test
                boolean hasAttempted = fullVstepTestHistoryRepository.existsByUserIdAndTestIdAndStatus(
                    userId, test.getId(), ETestStatus.COMPLETED);
                
                // Get highest score for this test
                java.math.BigDecimal highestScore = fullVstepTestHistoryRepository
                    .findTopScoreByUserIdAndTestId(userId, test.getId());
                
                // Get last completion time
                java.time.LocalDateTime lastCompletedAt = fullVstepTestHistoryRepository
                    .findLastCompletedTimeByUserIdAndTestId(userId, test.getId());
                
                return VstepTestOverviewResponse.builder()
                    .id(test.getId())
                    .name(test.getName())
                    .testLabel(test.getTestLabel())
                    .attemptCount(test.getAttemptCount())
                    .sectionsCount(sectionsCount.intValue())
                    .hasAttempted(hasAttempted)
                    .highestScore(highestScore)
                    .lastCompletedAt(lastCompletedAt)
                    .build();
            })
            .collect(Collectors.toList());

        return VstepTestListResponse.builder()
            .items(tests)
            .currentPage(testPage.getNumber())
            .pageSize(testPage.getSize())
            .totalItems(testPage.getTotalElements())
            .totalPages(testPage.getTotalPages())
            .build();
    }

    /**
     * Get VSTEP test detail by ID (overview with sections summary).
     */
    @Override
    @Transactional(readOnly = true)
    public VstepTestDetailResponse getVstepTestById(Long testId, Long userId) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, 
                "Test with ID " + testId + " not found"));
        
        // Verify it's a VSTEP test
        if (test.getTestLabel() != ETestLabel.VSTEP) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, 
                "Test with ID " + testId + " is not a VSTEP test (found: " + test.getTestLabel() + ")");
        }

        List<VstepSection> sections = vstepSectionRepository.findByTestId(testId);
        
        List<VstepSectionSummary> sectionSummaries = sections.stream()
            .map(section -> {
                // Count parts for this section
                long listeningPartsCount = listeningPartRepository.countBySectionId(section.getId());
                long readingPartsCount = readingPartRepository.countBySectionId(section.getId());
                long writingPartsCount = writingPartRepository.countBySectionId(section.getId());
                long speakingPartsCount = speakingPartRepository.countBySectionId(section.getId());
                int totalParts = (int) (listeningPartsCount + readingPartsCount 
                        + writingPartsCount + speakingPartsCount);
                
                // Count questions for this section
                long questionsCount = questionRepository.countBySectionId(section.getId());
                
                return VstepSectionSummary.builder()
                    .id(section.getId())
                    .skill(section.getSkill())
                    .durationMinutes(section.getDurationMinutes())
                    .name(section.getName())
                    .partsCount(totalParts)
                    .questionsCount((int) questionsCount)
                    .build();
            })
            .collect(Collectors.toList());
        
        // Fetch user's COMPLETED test histories for this test
        List<FullVstepTestHistory> histories = fullVstepTestHistoryRepository.findByUserIdAndTestIdAndStatus(
            userId, testId, ETestStatus.COMPLETED);
        List<TestHistorySummary> historySummaries = histories.stream()
            .map(history -> {
                // Get section histories for this full test history
                List<com.us.aivstep.entity.VstepSectionHistory> sectionHistories = 
                    vstepSectionHistoryRepository.findByFullTestHistoryId(history.getId());
                
                // Map section histories to SectionScoreSummary
                List<com.us.aivstep.dto.vstep.SectionScoreSummary> sectionScores = sectionHistories.stream()
                    .map(sectionHistory -> com.us.aivstep.dto.vstep.SectionScoreSummary.builder()
                        .sectionId(sectionHistory.getSection().getId())
                        .sectionName(sectionHistory.getSection().getName())
                        .skill(sectionHistory.getSection().getSkill())
                        .score(sectionHistory.getScore())
                        .build())
                    .collect(Collectors.toList());
                
                return TestHistorySummary.builder()
                    .id(history.getId())
                    .startTime(history.getStartTime())
                    .endTime(history.getEndTime())
                    .score(history.getScore())
                    .status(history.getStatus())
                    .sectionScores(sectionScores)
                    .build();
            })
            .collect(Collectors.toList());
        
        // Get last completion time
        java.time.LocalDateTime lastCompletedAt = fullVstepTestHistoryRepository
            .findLastCompletedTimeByUserIdAndTestId(userId, testId);

        return VstepTestDetailResponse.builder()
            .id(test.getId())
            .name(test.getName())
            .testLabel(test.getTestLabel())
            .attemptCount(test.getAttemptCount())
            .lastCompletedAt(lastCompletedAt)
            .sections(sectionSummaries)
            .userHistories(historySummaries)
            .build();
    }

    /**
     * Get VSTEP test full details (with all sections, parts and questions).
     */
    @Override
    @Transactional(readOnly = true)
    public VstepTestDetailResponse getVstepTestFull(Long testId) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, 
                "Test with ID " + testId + " not found"));
        
        // Verify it's a VSTEP test
        if (test.getTestLabel() != ETestLabel.VSTEP) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, 
                "Test with ID " + testId + " is not a VSTEP test (found: " + test.getTestLabel() + ")");
        }

        List<VstepSection> sections = vstepSectionRepository.findByTestId(testId);
        
        // Get full section details with all parts and questions  
        // We need all parts for full test view, so we'll fetch them directly
        List<VstepSectionDetailResponse> sectionDetails = new ArrayList<>();
        for (VstepSection section : sections) {
            VstepSectionDetailResponse detail = mapSectionToFullDetail(section);
            sectionDetails.add(detail);
        }

        return VstepTestDetailResponse.builder()
            .id(test.getId())
            .name(test.getName())
            .testLabel(test.getTestLabel())
            .attemptCount(test.getAttemptCount())
            .sectionsDetail(sectionDetails)
            .build();
    }

    /**
     * Update VSTEP test basic information.
     */
    @Override
    @Transactional
    public VstepTestDetailResponse updateVstepTest(Long testId, UpdateVstepTestRequest request) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, 
                "Test with ID " + testId + " not found"));
        
        // Verify it's a VSTEP test
        if (test.getTestLabel() != ETestLabel.VSTEP) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, 
                "Test with ID " + testId + " is not a VSTEP test (found: " + test.getTestLabel() + ")");
        }
        
        // Update fields if provided
        if (request.getName() != null && !request.getName().isBlank()) {
            test.setName(request.getName());
        }
        
        testRepository.save(test);
        
        // Return updated test detail (pass null for userId since admin doesn't need history)
        return getVstepTestById(testId, null);
    }

    /**
     * Delete VSTEP test (soft delete).
     * TODO: Implement soft delete when deleted_at field is added
     */
    @Override
    @Transactional
    public void deleteVstepTest(Long testId) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, 
                "Test with ID " + testId + " not found"));
        
        // Verify it's a VSTEP test
        if (test.getTestLabel() != ETestLabel.VSTEP) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, 
                "Test with ID " + testId + " is not a VSTEP test (found: " + test.getTestLabel() + ")");
        }
        
        // For now, do hard delete
        // TODO: Change to soft delete when deleted_at field is added
        testRepository.delete(test);
    }
    
    /**
     * Map VstepSection to full detail response with all parts.
     */
    private VstepSectionDetailResponse mapSectionToFullDetail(VstepSection section) {
        // Build unified parts list based on skill type
        List<VstepSectionDetailResponse.PartDetail> parts = new ArrayList<>();
        int totalQuestions = 0;
        
        switch (section.getSkill()) {
            case L -> {
                var listeningParts = listeningPartRepository.findBySectionId(section.getId());
                for (var part : listeningParts) {
                    int questionCount = questionRepository.countByListeningPartId(part.getId()).intValue();
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                        .id(part.getId())
                        .sectionId(section.getId())
                        .sectionSkill(section.getSkill().name())
                        .partNumber(Integer.parseInt(part.getPartNumber()))
                        .audio(part.getAudioUrl())
                        .transcript(part.getTranscript())
                        .questionCount(questionCount)
                        .build());
                    totalQuestions += questionCount;
                }
            }
            case R -> {
                var readingParts = readingPartRepository.findBySectionId(section.getId());
                for (var part : readingParts) {
                    int questionCount = questionRepository.countByReadingPartId(part.getId()).intValue();
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                        .id(part.getId())
                        .sectionId(section.getId())
                        .sectionSkill(section.getSkill().name())
                        .partNumber(Integer.parseInt(part.getPartNumber()))
                        .topic(part.getTopic())
                        .passage(part.getPassage())
                        .questionCount(questionCount)
                        .build());
                    totalQuestions += questionCount;
                }
            }
            case W -> {
                var writingParts = writingPartRepository.findBySectionId(section.getId());
                for (var part : writingParts) {
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                        .id(part.getId())
                        .sectionId(section.getId())
                        .sectionSkill(section.getSkill().name())
                        .partNumber(Integer.parseInt(part.getPartNumber()))
                        .description(part.getDescription())
                        .sample(part.getSample())
                        .questionCount(1)  // Writing tasks count as 1
                        .build());
                }
            }
            case S -> {
                var speakingParts = speakingPartRepository.findBySectionId(section.getId());
                for (var part : speakingParts) {
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                        .id(part.getId())
                        .sectionId(section.getId())
                        .sectionSkill(section.getSkill().name())
                        .partNumber(Integer.parseInt(part.getPartNumber()))
                        .name(part.getName())
                        .description(part.getDescription())
                        .questionCount(1)  // Speaking tasks count as 1
                        .build());
                }
            }
            default -> {
                throw new IllegalArgumentException("Unsupported skill type: " + section.getSkill());
            }
        }
        
        return VstepSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .parts(parts)  // Unified parts list
                .totalParts(parts.size())
                .totalQuestions(totalQuestions)
                .build();
    }
}
