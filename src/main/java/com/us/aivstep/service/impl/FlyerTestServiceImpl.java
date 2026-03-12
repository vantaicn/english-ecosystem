package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.TEST_NOT_FOUND;

import com.us.aivstep.dto.flyer.FlyerSectionScoreSummary;
import com.us.aivstep.dto.flyer.FlyerSectionSummary;
import com.us.aivstep.dto.flyer.FlyerTestDetailResponse;
import com.us.aivstep.dto.flyer.FlyerTestHistorySummary;
import com.us.aivstep.dto.flyer.FlyerTestListResponse;
import com.us.aivstep.dto.flyer.FlyerTestOverviewResponse;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.entity.FullFlyerTestHistory;
import com.us.aivstep.entity.Test;
import com.us.aivstep.enums.vstep.ETestLabel;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.repository.FlyerListeningPartRepository;
import com.us.aivstep.repository.FlyerQuestionRepository;
import com.us.aivstep.repository.FlyerReadingWritingPartRepository;
import com.us.aivstep.repository.FlyerSectionHistoryRepository;
import com.us.aivstep.repository.FlyerSectionRepository;
import com.us.aivstep.repository.FlyerSpeakingPartRepository;
import com.us.aivstep.repository.FullFlyerTestHistoryRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.service.FlyerTestService;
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
    private final FullFlyerTestHistoryRepository fullFlyerTestHistoryRepository;
    private final FlyerSectionHistoryRepository flyerSectionHistoryRepository;

    @Autowired
    public FlyerTestServiceImpl(TestRepository testRepository,
                                FlyerSectionRepository flyerSectionRepository,
                                FlyerListeningPartRepository listeningPartRepository,
                                FlyerReadingWritingPartRepository readingWritingPartRepository,
                                FlyerSpeakingPartRepository speakingPartRepository,
                                FlyerQuestionRepository questionRepository,
                                FullFlyerTestHistoryRepository fullFlyerTestHistoryRepository,
                                FlyerSectionHistoryRepository flyerSectionHistoryRepository) {
        this.testRepository = testRepository;
        this.flyerSectionRepository = flyerSectionRepository;
        this.listeningPartRepository = listeningPartRepository;
        this.readingWritingPartRepository = readingWritingPartRepository;
        this.speakingPartRepository = speakingPartRepository;
        this.questionRepository = questionRepository;
        this.fullFlyerTestHistoryRepository = fullFlyerTestHistoryRepository;
        this.flyerSectionHistoryRepository = flyerSectionHistoryRepository;
    }



    /**
     * Get paginated list of Flyer tests with optional status filter, name search, and sorting.
     */
    @Override
    @Transactional(readOnly = true)
    public FlyerTestListResponse getAllFlyerTests(
            String status, String search, String sortBy, String sortDir,
            Pageable pageable, Long userId) {

        Sort.Direction direction = "asc".equalsIgnoreCase(sortDir)
                ? Sort.Direction.ASC : Sort.Direction.DESC;
        boolean sortByHighestScore = "highestScore".equalsIgnoreCase(sortBy);

        Specification<Test> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();
            predicates.add(cb.equal(root.get("testLabel"), ETestLabel.FLYER));

            if (search != null && !search.isBlank()) {
                predicates.add(cb.like(cb.lower(root.get("name")),
                        "%" + search.trim().toLowerCase() + "%"));
            }

            if (status != null && !"all".equalsIgnoreCase(status) && userId != null) {
                if ("completed".equalsIgnoreCase(status)) {
                    List<Long> completedIds = fullFlyerTestHistoryRepository.findCompletedTestIdsByUserId(userId);
                    if (completedIds.isEmpty()) {
                        predicates.add(cb.disjunction());
                    } else {
                        predicates.add(root.get("id").in(completedIds));
                    }
                } else if ("not_started".equalsIgnoreCase(status)) {
                    List<Long> attemptedIds = fullFlyerTestHistoryRepository.findAttemptedTestIdsByUserId(userId);
                    if (!attemptedIds.isEmpty()) {
                        predicates.add(root.get("id").in(attemptedIds).not());
                    }
                }
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };

        if (sortByHighestScore) {
            List<Test> allTests = testRepository.findAll(spec, Sort.by(Sort.Direction.ASC, "id"));
            List<FlyerTestOverviewResponse> allResponses = allTests.stream()
                    .map(test -> buildFlyerOverview(test, userId))
                    .sorted(Comparator.<FlyerTestOverviewResponse, BigDecimal>comparing(
                            r -> r.getHighestScore() != null ? r.getHighestScore() : BigDecimal.ZERO,
                            direction == Sort.Direction.DESC
                                    ? Comparator.reverseOrder() : Comparator.naturalOrder()))
                    .collect(Collectors.toList());

            int pageNum = pageable.getPageNumber();
            int pageSize = pageable.getPageSize();
            int start = pageNum * pageSize;
            int end = Math.min(start + pageSize, allResponses.size());
            List<FlyerTestOverviewResponse> pageItems = start < allResponses.size()
                    ? allResponses.subList(start, end) : List.of();

            return FlyerTestListResponse.builder()
                    .tests(pageItems)
                    .total((int) allResponses.size())
                    .totalPages((int) Math.ceil((double) allResponses.size() / pageSize))
                    .page(pageNum + 1)
                    .size(pageSize)
                    .build();
        } else {
            String sortField = mapFlyerTestSortField(sortBy);
            Pageable sortedPage = PageRequest.of(
                    pageable.getPageNumber(), pageable.getPageSize(), Sort.by(direction, sortField));
            Page<Test> testPage = testRepository.findAll(spec, sortedPage);

            List<FlyerTestOverviewResponse> tests = testPage.getContent().stream()
                    .map(test -> buildFlyerOverview(test, userId))
                    .collect(Collectors.toList());

            return FlyerTestListResponse.builder()
                    .tests(tests)
                    .total((int) testPage.getTotalElements())
                    .totalPages(testPage.getTotalPages())
                    .page(testPage.getNumber() + 1)
                    .size(testPage.getSize())
                    .build();
        }
    }

    private String mapFlyerTestSortField(String sortBy) {
        if (sortBy == null) return "id";
        return switch (sortBy.toLowerCase()) {
            case "name" -> "name";
            case "attemptcount" -> "attemptCount";
            default -> "id";
        };
    }

    private FlyerTestOverviewResponse buildFlyerOverview(Test test, Long userId) {
        Long sectionsCount = flyerSectionRepository.countByTestId(test.getId());
        boolean hasAttempted = userId != null && fullFlyerTestHistoryRepository
                .existsByUserIdAndTestIdAndStatus(userId, test.getId(), ETestStatus.COMPLETED);
        BigDecimal highestScore = userId != null
                ? fullFlyerTestHistoryRepository.findTopScoreByUserIdAndTestId(userId, test.getId())
                : null;
        LocalDateTime lastCompletedAt = userId != null
                ? fullFlyerTestHistoryRepository.findLastCompletedTimeByUserIdAndTestId(userId, test.getId())
                : null;

        return FlyerTestOverviewResponse.builder()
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

        // Fetch user's COMPLETED test histories for this test
        List<FullFlyerTestHistory> histories = fullFlyerTestHistoryRepository.findByUserIdAndTestIdAndStatus(
            userId, testId, ETestStatus.COMPLETED);
        List<FlyerTestHistorySummary> historySummaries = histories.stream()
            .map(history -> {
                // Get section histories for this full test history
                List<com.us.aivstep.entity.FlyerSectionHistory> sectionHistories = 
                    flyerSectionHistoryRepository.findByFullTestHistoryId(history.getId());
                
                // Map section histories to SectionScoreSummary
                List<FlyerSectionScoreSummary> sectionScores = sectionHistories.stream()
                    .map(sectionHistory -> FlyerSectionScoreSummary.builder()
                        .sectionId(sectionHistory.getSection().getId())
                        .sectionName(sectionHistory.getSection().getName())
                        .skill(sectionHistory.getSection().getSkill())
                        .score(sectionHistory.getScore())
                        .build())
                    .collect(Collectors.toList());
                
                return FlyerTestHistorySummary.builder()
                    .id(history.getId())
                    .startTime(history.getStartTime())
                    .endTime(history.getEndTime())
                    .score(history.getScore())
                    .status(history.getStatus())
                    .sectionScores(sectionScores)
                    .build();
            })
            .collect(Collectors.toList());

        return FlyerTestDetailResponse.builder()
            .id(test.getId())
            .name(test.getName())
            .testLabel(test.getTestLabel())
            .attemptCount(test.getAttemptCount())
            .sections(sectionSummaries)
            .userHistories(historySummaries)
            .build();
    }

    /**
     * Get Flyer test full details - same as getFlyerTestById (no parts detail).
     */
    @Override
    @Transactional(readOnly = true)
    public FlyerTestDetailResponse getFlyerTestFull(Long testId) {
        return getFlyerTestById(testId, null);
    }


}

