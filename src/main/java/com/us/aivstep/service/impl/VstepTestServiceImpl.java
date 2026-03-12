package com.us.aivstep.service.impl;


import com.us.aivstep.dto.vstep.TestHistorySummary;
import com.us.aivstep.dto.vstep.UpdateVstepTestRequest;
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
import jakarta.persistence.criteria.Predicate;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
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
     * Get paginated list of VSTEP tests with optional status filter, name search, and sorting.
     */
    @Override
    @Transactional(readOnly = true)
    public VstepTestListResponse getAllVstepTests(
            String status, String search, String sortBy, String sortDir,
            Pageable pageable, Long userId) {

        Sort.Direction direction = "asc".equalsIgnoreCase(sortDir)
                ? Sort.Direction.ASC : Sort.Direction.DESC;
        boolean sortByHighestScore = "highestScore".equalsIgnoreCase(sortBy);

        // Build specification
        Specification<Test> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();
            predicates.add(cb.equal(root.get("testLabel"), ETestLabel.VSTEP));

            if (search != null && !search.isBlank()) {
                predicates.add(cb.like(cb.lower(root.get("name")),
                        "%" + search.trim().toLowerCase() + "%"));
            }

            if (status != null && !"all".equalsIgnoreCase(status) && userId != null) {
                if ("completed".equalsIgnoreCase(status)) {
                    List<Long> completedIds = fullVstepTestHistoryRepository.findCompletedTestIdsByUserId(userId);
                    if (completedIds.isEmpty()) {
                        predicates.add(cb.disjunction());
                    } else {
                        predicates.add(root.get("id").in(completedIds));
                    }
                } else if ("not_started".equalsIgnoreCase(status)) {
                    List<Long> attemptedIds = fullVstepTestHistoryRepository.findAttemptedTestIdsByUserId(userId);
                    if (!attemptedIds.isEmpty()) {
                        predicates.add(root.get("id").in(attemptedIds).not());
                    }
                }
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };

        if (sortByHighestScore) {
            // Fetch all matching tests, sort by per-user highestScore in Java, then paginate
            List<Test> allTests = testRepository.findAll(spec, Sort.by(Sort.Direction.ASC, "id"));
            List<VstepTestOverviewResponse> allResponses = allTests.stream()
                    .map(test -> buildVstepOverview(test, userId))
                    .sorted(Comparator.<VstepTestOverviewResponse, BigDecimal>comparing(
                            r -> r.getHighestScore() != null ? r.getHighestScore() : BigDecimal.ZERO,
                            direction == Sort.Direction.DESC
                                    ? Comparator.reverseOrder() : Comparator.naturalOrder()))
                    .collect(Collectors.toList());

            int pageNum = pageable.getPageNumber();
            int pageSize = pageable.getPageSize();
            int start = pageNum * pageSize;
            int end = Math.min(start + pageSize, allResponses.size());
            List<VstepTestOverviewResponse> pageItems = start < allResponses.size()
                    ? allResponses.subList(start, end) : List.of();

            return VstepTestListResponse.builder()
                    .items(pageItems)
                    .currentPage(pageNum)
                    .pageSize(pageSize)
                    .totalItems((long) allResponses.size())
                    .totalPages((int) Math.ceil((double) allResponses.size() / pageSize))
                    .build();
        } else {
            String sortField = mapVstepTestSortField(sortBy);
            Pageable sortedPage = PageRequest.of(
                    pageable.getPageNumber(), pageable.getPageSize(), Sort.by(direction, sortField));
            Page<Test> testPage = testRepository.findAll(spec, sortedPage);

            List<VstepTestOverviewResponse> tests = testPage.getContent().stream()
                    .map(test -> buildVstepOverview(test, userId))
                    .collect(Collectors.toList());

            return VstepTestListResponse.builder()
                    .items(tests)
                    .currentPage(testPage.getNumber())
                    .pageSize(testPage.getSize())
                    .totalItems(testPage.getTotalElements())
                    .totalPages(testPage.getTotalPages())
                    .build();
        }
    }

    private String mapVstepTestSortField(String sortBy) {
        if (sortBy == null) return "id";
        return switch (sortBy.toLowerCase()) {
            case "name" -> "name";
            case "attemptcount" -> "attemptCount";
            default -> "id"; // createdAt maps to id
        };
    }

    private VstepTestOverviewResponse buildVstepOverview(Test test, Long userId) {
        Long sectionsCount = vstepSectionRepository.countByTestId(test.getId());
        boolean hasAttempted = fullVstepTestHistoryRepository.existsByUserIdAndTestIdAndStatus(
                userId, test.getId(), ETestStatus.COMPLETED);
        BigDecimal highestScore = fullVstepTestHistoryRepository
                .findTopScoreByUserIdAndTestId(userId, test.getId());
        LocalDateTime lastCompletedAt = fullVstepTestHistoryRepository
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
                
                // Count questions for this section (sum from listening + reading parts)
                long listeningQuestions = listeningPartRepository.findBySectionId(section.getId())
                        .stream().mapToLong(p -> questionRepository.countByPartId(p.getId())).sum();
                long readingQuestions = readingPartRepository.findBySectionId(section.getId())
                        .stream().mapToLong(p -> questionRepository.countByPartId(p.getId())).sum();
                long questionsCount = listeningQuestions + readingQuestions;
                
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

        return VstepTestDetailResponse.builder()
            .id(test.getId())
            .name(test.getName())
            .testLabel(test.getTestLabel())
            .attemptCount(test.getAttemptCount())
            .sections(sectionSummaries)
            .userHistories(historySummaries)
            .build();
    }

    /**
     * Get VSTEP test full details - same as getVstepTestById without user history.
     */
    @Override
    @Transactional(readOnly = true)
    public VstepTestDetailResponse getVstepTestFull(Long testId) {
        return getVstepTestById(testId, null);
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
        
        // Handle section updates
        if (request.getListeningSectionId() != null || request.getReadingSectionId() != null || 
            request.getWritingSectionId() != null || request.getSpeakingSectionId() != null) {
            
            List<VstepSection> currentSections = vstepSectionRepository.findByTestId(testId);
            
            updateSectionIfProvided(test, currentSections, request.getListeningSectionId(), com.us.aivstep.enums.vstep.EVstepSkill.L);
            updateSectionIfProvided(test, currentSections, request.getReadingSectionId(), com.us.aivstep.enums.vstep.EVstepSkill.R);
            updateSectionIfProvided(test, currentSections, request.getWritingSectionId(), com.us.aivstep.enums.vstep.EVstepSkill.W);
            updateSectionIfProvided(test, currentSections, request.getSpeakingSectionId(), com.us.aivstep.enums.vstep.EVstepSkill.S);
        }
        
        testRepository.save(test);
        
        // Return updated test detail (pass null for userId since admin doesn't need history)
        return getVstepTestById(testId, null);
    }

    private void updateSectionIfProvided(Test test, List<VstepSection> currentSections, Long newSectionId, com.us.aivstep.enums.vstep.EVstepSkill skill) {
        if (newSectionId == null) {
            return;
        }
        
        VstepSection currentSection = currentSections.stream()
            .filter(s -> s.getSkill() == skill)
            .findFirst()
            .orElse(null);
            
        // If the new section ID is the same as the current one, do nothing
        if (currentSection != null && currentSection.getId().equals(newSectionId)) {
            return;
        }
        
        // Fetch new section
        VstepSection newSection = vstepSectionRepository.findById(newSectionId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, 
                "Section with ID " + newSectionId + " not found"));
                
        // Validate new section
        if (newSection.getSkill() != skill) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, 
                "Section " + newSectionId + " is not a " + skill.name() + " section");
        }
        
        if (newSection.getTest() != null) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, 
                "Section " + newSectionId + " is already linked to test " + newSection.getTest().getId());
        }
        
        // Unlink current section
        if (currentSection != null) {
            currentSection.setTest(null);
            vstepSectionRepository.save(currentSection);
        }
        
        // Link new section
        newSection.setTest(test);
        vstepSectionRepository.save(newSection);
    }

}
