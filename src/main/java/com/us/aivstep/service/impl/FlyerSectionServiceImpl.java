package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.flyer.CreateFlyerSectionRequest;
import com.us.aivstep.dto.flyer.CreateFlyerSectionResponse;
import com.us.aivstep.dto.flyer.FlyerQuestionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.dto.flyer.FlyerSectionOverviewResponse;
import com.us.aivstep.dto.flyer.ListeningPartDetailResponse;
import com.us.aivstep.dto.flyer.ReadingWritingPartDetailResponse;
import com.us.aivstep.dto.flyer.SpeakingPartDetailResponse;
import com.us.aivstep.dto.flyer.UpdateFlyerSectionRequest;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.entity.Test;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.repository.FlyerListeningPartRepository;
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
    public Object getFlyerSectionById(Long id, List<Integer> partNumbers, Boolean includeAnswers, Long userId) {
        log.info("Getting Flyer section by ID: {}, partNumbers: {}, includeAnswers: {}", 
                id, partNumbers, includeAnswers);
        
        FlyerSection section = flyerSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        // Default includeAnswers to true if not provided
        boolean shouldIncludeAnswers = includeAnswers == null || includeAnswers;
        
        if (partNumbers == null || partNumbers.isEmpty()) {
            // Return overview without parts
            return mapToOverviewResponse(section, userId);
        } else {
            // Return detail with filtered parts
            return mapToDetailResponse(section, partNumbers, shouldIncludeAnswers);
        }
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
        return FlyerSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .listeningParts(null)
                .readingWritingParts(null)
                .speakingParts(null)
                .totalParts(0)
                .totalQuestions(0)
                .build();
    }
    
    /**
     * Map FlyerSection entity to detail response with part filtering.
     *
     * @param section the section entity
     * @param partNumbers list of part numbers to include
     * @param includeAnswers whether to include answers in questions
     * @return detail response with filtered parts
     */
    private FlyerSectionDetailResponse mapToDetailResponse(
            FlyerSection section, 
            List<Integer> partNumbers, 
            boolean includeAnswers) {
        // Fetch all parts for this section
        List<ListeningPartDetailResponse> listeningParts = listeningPartRepository
                .findBySectionId(section.getId()).stream()
                .filter(part -> partNumbers.contains(
                        part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : -1))
                .map(part -> {
                    ListeningPartDetailResponse response = ListeningPartDetailResponse.fromEntity(part);
                    if (!includeAnswers) {
                        removeAnswersFromQuestions(response.getQuestions());
                    }
                    return response;
                })
                .toList();
        
        List<ReadingWritingPartDetailResponse> readingWritingParts = readingWritingPartRepository
                .findBySectionId(section.getId()).stream()
                .filter(part -> partNumbers.contains(
                        part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : -1))
                .map(part -> {
                    ReadingWritingPartDetailResponse response = ReadingWritingPartDetailResponse.fromEntity(part);
                    if (!includeAnswers) {
                        removeAnswersFromQuestions(response.getQuestions());
                    }
                    return response;
                })
                .toList();
        
        List<SpeakingPartDetailResponse> speakingParts = speakingPartRepository
                .findBySectionId(section.getId()).stream()
                .filter(part -> partNumbers.contains(
                        part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : -1))
                .map(SpeakingPartDetailResponse::fromEntity)
                .toList();
        
        // Calculate totals for filtered parts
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
                .listeningParts(listeningParts.isEmpty() ? null : listeningParts)
                .readingWritingParts(readingWritingParts.isEmpty() ? null : readingWritingParts)
                .speakingParts(speakingParts.isEmpty() ? null : speakingParts)
                .totalParts(totalParts)
                .totalQuestions(totalQuestions)
                .build();
    }
    
    /**
     * Remove answers from questions (for practice mode).
     */
    private void removeAnswersFromQuestions(List<FlyerQuestionDetailResponse> questions) {
        if (questions != null) {
            questions.forEach(question -> {
                if (question.getAnswers() != null) {
                    question.getAnswers().forEach(answer -> answer.setIsCorrect(null));
                }
            });
        }
    }
}
