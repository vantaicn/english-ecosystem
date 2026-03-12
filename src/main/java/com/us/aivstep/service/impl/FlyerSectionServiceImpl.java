package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.flyer.FlyerSectionAdminDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionHistorySummary;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.dto.flyer.FlyerSectionOverviewResponse;
import com.us.aivstep.entity.FlyerListeningPart;
import com.us.aivstep.entity.FlyerPartAnswer;
import com.us.aivstep.entity.FlyerQuestion;
import com.us.aivstep.entity.FlyerReadingWritingPart;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.entity.FlyerSpeakingPart;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.repository.FlyerListeningPartRepository;
import com.us.aivstep.repository.FlyerPartAnswerRepository;
import com.us.aivstep.repository.FlyerQuestionRepository;
import com.us.aivstep.repository.FlyerReadingWritingPartRepository;
import com.us.aivstep.repository.FlyerSectionHistoryRepository;
import com.us.aivstep.repository.FlyerSectionRepository;
import com.us.aivstep.repository.FlyerSpeakingPartRepository;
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
    private final FlyerPartAnswerRepository flyerAnswerRepository;
    private final FlyerSectionHistoryRepository sectionHistoryRepository;
    

    
    @Override
    @Transactional(readOnly = true)
    public FlyerSectionListResponse getAllFlyerSections(
            EFlyerSkill skill,
            Long testId,
            Boolean standalone,
            String status,
            String search,
            Pageable pageable,
            Long userId
    ) {
        log.info("Getting Flyer sections - skill: {}, testId: {}, standalone: {}, status: {}, search: {}, page: {}, size: {}",
                skill, testId, standalone, status, search, pageable.getPageNumber(), pageable.getPageSize());
        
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

            if (search != null && !search.isBlank()) {
                predicates.add(cb.like(cb.lower(root.get("name")),
                        "%" + search.trim().toLowerCase() + "%"));
            }

            if (status != null && !"all".equalsIgnoreCase(status) && userId != null) {
                if ("completed".equalsIgnoreCase(status)) {
                    List<Long> completedIds = sectionHistoryRepository.findCompletedSectionIdsByUserId(userId);
                    if (completedIds.isEmpty()) {
                        predicates.add(cb.disjunction());
                    } else {
                        predicates.add(root.get("id").in(completedIds));
                    }
                } else if ("not_started".equalsIgnoreCase(status)) {
                    List<Long> attemptedIds = sectionHistoryRepository.findAttemptedSectionIdsByUserId(userId);
                    if (!attemptedIds.isEmpty()) {
                        predicates.add(root.get("id").in(attemptedIds).not());
                    }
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
        // Get attempt count for this section (from entity field, incremented on each attempt start)
        Integer attemptCount = section.getAttemptCount();
        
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
        int totalQuestions = questionRepository.countBySectionId(section.getId()).intValue();
        
        return FlyerSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .totalParts(totalParts)
                .totalQuestions(totalQuestions)
                .attemptCount(attemptCount)
                .userHistories(userHistories)
                .build();
    }
    

    
    @Override
    @Transactional(readOnly = true)
    public FlyerSectionAdminDetailResponse getSectionDetailWithAnswers(Long id) {
        log.info("Getting Flyer section exact detail with answers for ID: {}", id);
        
        FlyerSection section = flyerSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));

        List<FlyerSectionAdminDetailResponse.PartDetail> partDetails = new ArrayList<>();
        
        if (section.getSkill() == EFlyerSkill.L) {
             List<FlyerListeningPart> parts = listeningPartRepository.findBySectionId(id);
             parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
             for (FlyerListeningPart part : parts) {
                 partDetails.add(mapListeningPartToAdminDetail(part));
             }
        } else if (section.getSkill() == EFlyerSkill.RW) {
             List<FlyerReadingWritingPart> parts = readingWritingPartRepository.findBySectionId(id);
             parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
             for (FlyerReadingWritingPart part : parts) {
                 partDetails.add(mapReadingWritingPartToAdminDetail(part));
             }
        } else if (section.getSkill() == EFlyerSkill.S) {
             List<FlyerSpeakingPart> parts = speakingPartRepository.findBySectionId(id);
             parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
             for (FlyerSpeakingPart part : parts) {
                 partDetails.add(mapSpeakingPartToAdminDetail(part));
             }
        }

        return FlyerSectionAdminDetailResponse.builder()
                .sectionId(section.getId())
                .sectionName(section.getName())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .parts(partDetails)
                .build();
    }
    
    private FlyerSectionAdminDetailResponse.PartDetail mapListeningPartToAdminDetail(FlyerListeningPart part) {
        String partNum = part.getPartNumber();
        boolean isMatching = isMatchingTypePart(partNum);
        
        List<FlyerSectionAdminDetailResponse.AnswerChoiceAdmin> partChoices = null;
        if (isMatching) {
            List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(part.getId(), EFlyerQuestionType.L);
            partChoices = partAnswers.stream()
                .map(a -> FlyerSectionAdminDetailResponse.AnswerChoiceAdmin.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .isCorrect(a.getIsCorrect())
                    .build())
                .toList();
        }
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(part.getId(), EFlyerQuestionType.L);
        List<FlyerSectionAdminDetailResponse.QuestionAdminDetail> mappedQuestions = questions.stream()
            .map(q -> mapQuestionToAdminDetail(q))
            .toList();
            
        return FlyerSectionAdminDetailResponse.PartDetail.builder()
            .partId(part.getId())
            .partNumber(partNum)
            .questionCount(questions.size())
            .audioUrl(part.getAudioUrl())
            .content(part.getContent())
            .imageUrl(part.getImageUrl())
            .questions(mappedQuestions)
            .partAnswerChoices(partChoices)
            .build();
    }

    private FlyerSectionAdminDetailResponse.PartDetail mapReadingWritingPartToAdminDetail(FlyerReadingWritingPart part) {
        String partNum = part.getPartNumber();
        boolean isPoolAnswerType = isRwPoolAnswerTypePart(partNum);
        
        List<FlyerSectionAdminDetailResponse.AnswerChoiceAdmin> partChoices = null;
        if (isPoolAnswerType) {
            List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(part.getId(), EFlyerQuestionType.RW);
            partChoices = partAnswers.stream()
                .map(a -> FlyerSectionAdminDetailResponse.AnswerChoiceAdmin.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .isCorrect(a.getIsCorrect())
                    .build())
                .toList();
        }
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(part.getId(), EFlyerQuestionType.RW);
        List<FlyerSectionAdminDetailResponse.QuestionAdminDetail> mappedQuestions = questions.stream()
            .map(q -> mapQuestionToAdminDetail(q))
            .toList();
            
        return FlyerSectionAdminDetailResponse.PartDetail.builder()
            .partId(part.getId())
            .partNumber(partNum)
            .questionCount(questions.size())
            .content(part.getContent())
            .imageUrl(part.getImageUrl())
            .questions(mappedQuestions)
            .partAnswerChoices(partChoices)
            .build();
    }

    private FlyerSectionAdminDetailResponse.PartDetail mapSpeakingPartToAdminDetail(FlyerSpeakingPart part) {
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(part.getId(), EFlyerQuestionType.S);
        List<FlyerSectionAdminDetailResponse.QuestionAdminDetail> mappedQuestions = questions.stream()
            .map(q -> mapQuestionToAdminDetail(q))
            .toList();
            
        return FlyerSectionAdminDetailResponse.PartDetail.builder()
            .partId(part.getId())
            .partNumber(part.getPartNumber())
            .questionCount(questions.size())
            .audioUrl(part.getAudioUrl())
            .imageUrl(part.getImageUrl())
            .questions(mappedQuestions)
            .build();
    }

    private FlyerSectionAdminDetailResponse.QuestionAdminDetail mapQuestionToAdminDetail(FlyerQuestion question) {
        List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(question.getId());
        List<FlyerSectionAdminDetailResponse.AnswerChoiceAdmin> choices = answers.stream()
            .map(a -> FlyerSectionAdminDetailResponse.AnswerChoiceAdmin.builder()
                .answerId(a.getId())
                .content(a.getContent())
                .imageUrl(a.getImageUrl())
                .isCorrect(a.getIsCorrect())
                .build())
            .toList();
            
        return FlyerSectionAdminDetailResponse.QuestionAdminDetail.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .explanation(question.getExplanation())
            .answerChoices(choices.isEmpty() ? null : choices)
            .build();
    }

    /* Helpers for identifying part types */
    private boolean isMatchingTypePart(String partNumber) {
        if (partNumber == null) return false;
        try {
            int num = Integer.parseInt(partNumber);
            return num == 1 || num == 3 || num == 5;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    private boolean isRwPoolAnswerTypePart(String partNumber) {
        if (partNumber == null) return false;
        try {
            int num = Integer.parseInt(partNumber);
            return num >= 1 && num <= 3;
        } catch (NumberFormatException e) {
            return false;
        }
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
                .isStandalone(section.getTest() == null)
                .attemptCount(section.getAttemptCount());
        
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
    

}

