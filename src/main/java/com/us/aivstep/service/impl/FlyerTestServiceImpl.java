package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.TEST_NOT_FOUND;

import com.us.aivstep.dto.flyer.CreateFlyerTestRequest;
import com.us.aivstep.dto.flyer.CreateFlyerTestResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionRequest;
import com.us.aivstep.dto.flyer.FlyerSectionSummary;
import com.us.aivstep.dto.flyer.FlyerTestDetailResponse;
import com.us.aivstep.dto.flyer.FlyerTestListResponse;
import com.us.aivstep.dto.flyer.FlyerTestOverviewResponse;
import com.us.aivstep.dto.flyer.ListeningPartDetailResponse;
import com.us.aivstep.dto.flyer.ReadingWritingPartDetailResponse;
import com.us.aivstep.dto.flyer.SpeakingPartDetailResponse;
import com.us.aivstep.dto.flyer.UpdateFlyerTestRequest;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.entity.Test;
import com.us.aivstep.enums.vstep.ETestLabel;
import com.us.aivstep.repository.FlyerListeningPartRepository;
import com.us.aivstep.repository.FlyerQuestionRepository;
import com.us.aivstep.repository.FlyerReadingWritingPartRepository;
import com.us.aivstep.repository.FlyerSectionRepository;
import com.us.aivstep.repository.FlyerSpeakingPartRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.service.FlyerTestService;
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
 * Implementation of FlyerTestService for Flyer test management operations.
 */
@Service
public class FlyerTestServiceImpl implements FlyerTestService {

    private final TestRepository testRepository;
    private final FlyerSectionRepository flyerSectionRepository;
    private final FlyerListeningPartRepository listeningPartRepository;
    private final FlyerReadingWritingPartRepository readingWritingPartRepository;
    private final FlyerSpeakingPartRepository speakingPartRepository;
    private final FlyerQuestionRepository questionRepository;

    @Autowired
    public FlyerTestServiceImpl(TestRepository testRepository,
                                FlyerSectionRepository flyerSectionRepository,
                                FlyerListeningPartRepository listeningPartRepository,
                                FlyerReadingWritingPartRepository readingWritingPartRepository,
                                FlyerSpeakingPartRepository speakingPartRepository,
                                FlyerQuestionRepository questionRepository) {
        this.testRepository = testRepository;
        this.flyerSectionRepository = flyerSectionRepository;
        this.listeningPartRepository = listeningPartRepository;
        this.readingWritingPartRepository = readingWritingPartRepository;
        this.speakingPartRepository = speakingPartRepository;
        this.questionRepository = questionRepository;
    }

    /**
     * Create a new Flyer test with sections.
     */
    @Override
    @Transactional
    public CreateFlyerTestResponse createFlyerTest(CreateFlyerTestRequest request) {
        // Create test entity
        Test test = Test.builder()
            .name(request.getName())
            .testLabel(ETestLabel.FLYER)
            .attemptCount(0)
            .build();
        
        Test savedTest = testRepository.save(test);
        
        // Create sections
        List<FlyerSection> sections = new ArrayList<>();
        for (FlyerSectionRequest sectionRequest : request.getSections()) {
            FlyerSection section = FlyerSection.builder()
                .skill(sectionRequest.getSkill())
                .durationMinutes(sectionRequest.getDurationMinutes())
                .name(sectionRequest.getName())
                .attemptCount(0)
                .test(savedTest)
                .build();
            
            sections.add(section);
        }
        
        flyerSectionRepository.saveAll(sections);
        
        return CreateFlyerTestResponse.builder()
            .id(savedTest.getId())
            .name(savedTest.getName())
            .sectionsCount(sections.size())
            .build();
    }

    /**
     * Get paginated list of Flyer tests.
     */
    @Override
    @Transactional(readOnly = true)
    public FlyerTestListResponse getAllFlyerTests(Pageable pageable, Long userId) {
        Page<Test> testPage = testRepository.findByTestLabel(ETestLabel.FLYER, pageable);
        
        List<FlyerTestOverviewResponse> tests = testPage.getContent().stream()
            .map(test -> {
                Long sectionsCount = flyerSectionRepository.countByTestId(test.getId());
                return FlyerTestOverviewResponse.builder()
                    .id(test.getId())
                    .name(test.getName())
                    .testLabel(test.getTestLabel())
                    .attemptCount(test.getAttemptCount())
                    .sectionsCount(sectionsCount.intValue())
                    .build();
            })
            .collect(Collectors.toList());

        return FlyerTestListResponse.builder()
            .tests(tests)
            .total((int) testPage.getTotalElements())
            .totalPages(testPage.getTotalPages())
            .page(testPage.getNumber() + 1)
            .size(testPage.getSize())
            .build();
    }

    /**
     * Get Flyer test detail by ID (overview with sections summary).
     */
    @Override
    @Transactional(readOnly = true)
    public FlyerTestDetailResponse getFlyerTestById(Long testId, Long userId) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, TEST_NOT_FOUND));
        
        // Verify it's a Flyer test
        if (test.getTestLabel() != ETestLabel.FLYER) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Test is not a Flyer test");
        }

        List<FlyerSection> sections = flyerSectionRepository.findByTestId(testId);
        
        List<FlyerSectionSummary> sectionSummaries = sections.stream()
            .map(section -> {
                // Count parts for this section
                long listeningPartsCount = listeningPartRepository.countBySectionId(section.getId());
                long readingWritingPartsCount = readingWritingPartRepository.countBySectionId(section.getId());
                long speakingPartsCount = speakingPartRepository.countBySectionId(section.getId());
                int totalParts = (int) (listeningPartsCount + readingWritingPartsCount + speakingPartsCount);
                
                // Count questions for this section
                long questionsCount = questionRepository.countBySectionId(section.getId());
                
                return FlyerSectionSummary.builder()
                    .id(section.getId())
                    .skill(section.getSkill())
                    .durationMinutes(section.getDurationMinutes())
                    .name(section.getName())
                    .partsCount(totalParts)
                    .questionsCount((int) questionsCount)
                    .build();
            })
            .collect(Collectors.toList());

        return FlyerTestDetailResponse.builder()
            .id(test.getId())
            .name(test.getName())
            .testLabel(test.getTestLabel())
            .attemptCount(test.getAttemptCount())
            .sections(sectionSummaries)
            .build();
    }

    /**
     * Get Flyer test full details (with all sections, parts and questions).
     */
    @Override
    @Transactional(readOnly = true)
    public FlyerTestDetailResponse getFlyerTestFull(Long testId) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, TEST_NOT_FOUND));
        
        // Verify it's a Flyer test
        if (test.getTestLabel() != ETestLabel.FLYER) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Test is not a Flyer test");
        }

        List<FlyerSection> sections = flyerSectionRepository.findByTestId(testId);
        
        // Get full section details with all parts and questions  
        List<FlyerSectionDetailResponse> sectionDetails = new ArrayList<>();
        for (FlyerSection section : sections) {
            FlyerSectionDetailResponse detail = mapSectionToFullDetail(section);
            sectionDetails.add(detail);
        }

        return FlyerTestDetailResponse.builder()
            .id(test.getId())
            .name(test.getName())
            .testLabel(test.getTestLabel())
            .attemptCount(test.getAttemptCount())
            .sectionsDetail(sectionDetails)
            .build();
    }

    /**
     * Update Flyer test basic information.
     */
    @Override
    @Transactional
    public FlyerTestDetailResponse updateFlyerTest(Long testId, UpdateFlyerTestRequest request) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, TEST_NOT_FOUND));
        
        // Verify it's a Flyer test
        if (test.getTestLabel() != ETestLabel.FLYER) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Test is not a Flyer test");
        }
        
        // Update fields if provided
        if (request.getName() != null && !request.getName().isBlank()) {
            test.setName(request.getName());
        }
        
        testRepository.save(test);
        
        // Return updated test detail
        return getFlyerTestById(testId, null);
    }

    /**
     * Delete Flyer test (soft delete).
     * TODO: Implement soft delete when deleted_at field is added
     */
    @Override
    @Transactional
    public void deleteFlyerTest(Long testId) {
        Test test = testRepository.findById(testId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, TEST_NOT_FOUND));
        
        // Verify it's a Flyer test
        if (test.getTestLabel() != ETestLabel.FLYER) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Test is not a Flyer test");
        }
        
        // For now, do hard delete
        // TODO: Change to soft delete when deleted_at field is added
        testRepository.delete(test);
    }
    
    /**
     * Map FlyerSection to full detail response with all parts.
     */
    private FlyerSectionDetailResponse mapSectionToFullDetail(FlyerSection section) {
        // Fetch all parts
        List<ListeningPartDetailResponse> listeningParts = listeningPartRepository
                .findBySectionId(section.getId()).stream()
                .map(ListeningPartDetailResponse::fromEntity)
                .collect(Collectors.toList());
        
        List<ReadingWritingPartDetailResponse> readingWritingParts = readingWritingPartRepository
                .findBySectionId(section.getId()).stream()
                .map(ReadingWritingPartDetailResponse::fromEntity)
                .collect(Collectors.toList());
        
        List<SpeakingPartDetailResponse> speakingParts = speakingPartRepository
                .findBySectionId(section.getId()).stream()
                .map(SpeakingPartDetailResponse::fromEntity)
                .collect(Collectors.toList());
        
        int totalParts = listeningParts.size() + readingWritingParts.size() + speakingParts.size();
        
        int totalQuestions = listeningParts.stream()
                .mapToInt(ListeningPartDetailResponse::getQuestionCount)
                .sum()
                + readingWritingParts.stream()
                .mapToInt(ReadingWritingPartDetailResponse::getQuestionCount)
                .sum();
        
        return FlyerSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .listeningParts(listeningParts)
                .readingWritingParts(readingWritingParts)
                .speakingParts(speakingParts)
                .totalParts(totalParts)
                .totalQuestions(totalQuestions)
                .build();
    }
}
