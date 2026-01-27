package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.flyer.CreateFlyerSectionRequest;
import com.us.aivstep.dto.flyer.CreateFlyerSectionResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionHistorySummary;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.dto.flyer.FlyerSectionOverviewResponse;
import com.us.aivstep.dto.flyer.UpdateFlyerSectionRequest;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.entity.Test;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.repository.FlyerListeningPartRepository;
import com.us.aivstep.repository.FlyerQuestionRepository;
import com.us.aivstep.repository.FlyerReadingWritingPartRepository;
import com.us.aivstep.repository.FlyerSectionHistoryRepository;
import com.us.aivstep.repository.FlyerSectionRepository;
import com.us.aivstep.repository.FlyerSpeakingPartRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.service.FlyerSectionService;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of FlyerSectionService.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class FlyerSectionServiceImpl implements FlyerSectionService {
    
    private final FlyerSectionRepository flyerSectionRepository;
    private final FlyerListeningPartRepository listeningPartRepository;
    private final FlyerReadingWritingPartRepository readingWritingPartRepository;
    private final FlyerSpeakingPartRepository speakingPartRepository;
    private final FlyerQuestionRepository questionRepository;
    private final TestRepository testRepository;
    private final FlyerSectionHistoryRepository sectionHistoryRepository;
    
    @Override
    @Transactional
    public CreateFlyerSectionResponse createFlyerSection(CreateFlyerSectionRequest request) {
        log.info("Creating Flyer section with skill: {}", request.getSkill());
        
        // Build section entity
        FlyerSection.FlyerSectionBuilder sectionBuilder = FlyerSection.builder()
                .skill(request.getSkill())
                .durationMinutes(request.getDurationMinutes())
                .name(request.getName());
        
        // Attach to test if testId is provided
        if (request.getTestId() != null) {
            Test test = testRepository.findById(request.getTestId())
                    .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.TEST_NOT_FOUND));
            sectionBuilder.test(test);
        }
        
        FlyerSection section = sectionBuilder.build();
        FlyerSection savedSection = flyerSectionRepository.save(section);
        
        log.info("Created Flyer section with ID: {}", savedSection.getId());
        
        return CreateFlyerSectionResponse.builder()
                .message(Message.SECTION_CREATE_SUCCESS)
                .section(mapToDetailResponseWithoutParts(savedSection))
                .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public FlyerSectionListResponse getAllFlyerSections(
            EFlyerSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable,
            Long userId
    ) {
        log.info("Getting Flyer sections - skill: {}, testId: {}, standalone: {}, page: {}, size: {}",
                skill, testId, standalone, pageable.getPageNumber(), pageable.getPageSize());
        
        // Build specification with filters
        Specification<FlyerSection> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();
            
            if (skill != null) {
                predicates.add(cb.equal(root.get("skill"), skill));
            }
            
            if (testId != null) {
                predicates.add(cb.equal(root.get("test").get("id"), testId));
            }
            
            if (standalone != null) {
                if (standalone) {
                    predicates.add(cb.isNull(root.get("test")));
                } else {
                    predicates.add(cb.isNotNull(root.get("test")));
                }
            }
            
            return cb.and(predicates.toArray(new Predicate[0]));
        };
        
        Page<FlyerSection> sectionsPage = flyerSectionRepository.findAll(spec, pageable);
        
        List<FlyerSectionOverviewResponse> sections = sectionsPage.getContent().stream()
                .map(section -> mapToOverviewResponse(section, userId))
                .toList();
        
        return FlyerSectionListResponse.builder()
                .sections(sections)
                .page(pageable.getPageNumber())
                .size(pageable.getPageSize())
                .total(sectionsPage.getTotalElements())
                .pages(sectionsPage.getTotalPages())
                .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public FlyerSectionDetailResponse getFlyerSectionById(Long id, Long userId) {
        log.info("Getting Flyer section by ID: {}", id);
        
        FlyerSection section = flyerSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        return mapToOverviewDetailResponse(section, userId);
    }
    
    /**
     * Map FlyerSection to detail response with basic info and user histories (no parts).
     */
    private FlyerSectionDetailResponse mapToOverviewDetailResponse(FlyerSection section, Long userId) {
        // Get attempt count for this section
        Integer attemptCount = sectionHistoryRepository.countBySectionIdAndStatus(
                section.getId(), com.us.aivstep.enums.vstep.ETestStatus.COMPLETED);
        
        // Get user histories if userId is provided (only COMPLETED)
        List<FlyerSectionHistorySummary> userHistories = null;
        if (userId != null) {
            userHistories = sectionHistoryRepository.findBySectionIdAndUserIdAndStatus(
                    section.getId(), userId, com.us.aivstep.enums.vstep.ETestStatus.COMPLETED)
                    .stream()
                    .map(history -> FlyerSectionHistorySummary.builder()
                            .id(history.getId())
                            .startTime(history.getStartTime())
                            .endTime(history.getEndTime())
                            .score(history.getScore())
                            .status(history.getStatus())
                            .build())
                    .toList();
        }
        
        int totalParts = section.getPartCount();
        
        return FlyerSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .totalParts(totalParts)
                .totalQuestions(0) // Not available without loading parts
                .attemptCount(attemptCount)
                .userHistories(userHistories)
                .build();
    }
    
    @Override
    @Transactional
    public FlyerSectionDetailResponse updateFlyerSection(Long id, UpdateFlyerSectionRequest request) {
        log.info("Updating Flyer section with ID: {}", id);
        
        FlyerSection section = flyerSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        // Update fields if provided
        if (request.getSkill() != null) {
            section.setSkill(request.getSkill());
        }
        
        if (request.getDurationMinutes() != null) {
            section.setDurationMinutes(request.getDurationMinutes());
        }
        
        if (request.getName() != null) {
            section.setName(request.getName());
        }
        
        // Update test relationship
        if (request.getTestId() != null) {
            Test test = testRepository.findById(request.getTestId())
                    .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.TEST_NOT_FOUND));
            section.setTest(test);
        } else if (request.getTestId() == null && request.getName() != null) {
            // If testId is explicitly null in request, make it standalone
            section.setTest(null);
        }
        
        FlyerSection updatedSection = flyerSectionRepository.save(section);
        
        log.info("Updated Flyer section with ID: {}", id);
        
        return mapToDetailResponseWithoutParts(updatedSection);
    }
    
    @Override
    @Transactional
    public void deleteFlyerSection(Long id) {
        log.info("Deleting Flyer section with ID: {}", id);
        
        FlyerSection section = flyerSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        // Hard delete
        flyerSectionRepository.delete(section);
        
        log.info("Deleted Flyer section with ID: {}", id);
    }
    
    /**
     * Map FlyerSection entity to overview response.
     */
    private FlyerSectionOverviewResponse mapToOverviewResponse(FlyerSection section, Long userId) {
        FlyerSectionOverviewResponse.FlyerSectionOverviewResponseBuilder builder = 
            FlyerSectionOverviewResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .partCount(section.getPartCount())
                .isStandalone(section.getTest() == null);
        
        // Add user progress tracking if userId is provided
        if (userId != null && sectionHistoryRepository != null) {
            log.debug("Fetching progress for userId={}, sectionId={}", userId, section.getId());
            
            boolean hasAttempted = sectionHistoryRepository.existsByUserIdAndSectionIdAndStatus(
                userId, section.getId(), com.us.aivstep.enums.vstep.ETestStatus.COMPLETED);
            
            java.math.BigDecimal highestScore = sectionHistoryRepository
                .findTopScoreByUserIdAndSectionId(userId, section.getId());
            
            java.time.LocalDateTime lastCompletedAt = sectionHistoryRepository
                .findLastCompletedTimeByUserIdAndSectionId(userId, section.getId());
            
            log.debug("Progress results - hasAttempted={}, highestScore={}, lastCompletedAt={}", 
                hasAttempted, highestScore, lastCompletedAt);
            
            builder.hasAttempted(hasAttempted)
                   .highestScore(highestScore)
                   .lastCompletedAt(lastCompletedAt);
        }
        
        return builder.build();
    }
    
    /**
     * Map FlyerSection entity to detail response without parts (for create/update).
     */
    private FlyerSectionDetailResponse mapToDetailResponseWithoutParts(FlyerSection section) {
        // Count total parts
        long listeningCount = listeningPartRepository.countBySectionId(section.getId());
        long rwCount = readingWritingPartRepository.countBySectionId(section.getId());
        long speakingCount = speakingPartRepository.countBySectionId(section.getId());
        int totalParts = (int) (listeningCount + rwCount + speakingCount);
        
        // Count total questions
        long totalQuestions = questionRepository.countBySectionId(section.getId());
        
        return FlyerSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .totalParts(totalParts)
                .totalQuestions((int) totalQuestions)
                .build();
    }
}

