package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.flyer.FlyerQuestionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.dto.flyer.FlyerSectionOverviewResponse;
import com.us.aivstep.dto.flyer.ListeningPartDetailResponse;
import com.us.aivstep.dto.flyer.ReadingWritingPartDetailResponse;
import com.us.aivstep.dto.flyer.SpeakingPartDetailResponse;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.repository.FlyerListeningPartRepository;
import com.us.aivstep.repository.FlyerReadingWritingPartRepository;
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
    
    @Override
    @Transactional(readOnly = true)
    public FlyerSectionListResponse getAllFlyerSections(
            EFlyerSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable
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
                .map(this::mapToOverviewResponse)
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
    public Object getFlyerSectionById(Long id, List<Integer> partNumbers, Boolean includeAnswers) {
        log.info("Getting Flyer section by ID: {}, partNumbers: {}, includeAnswers: {}", 
                id, partNumbers, includeAnswers);
        
        FlyerSection section = flyerSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        // Default includeAnswers to true if not provided
        boolean shouldIncludeAnswers = includeAnswers == null || includeAnswers;
        
        if (partNumbers == null || partNumbers.isEmpty()) {
            // Return overview without parts
            return mapToOverviewResponse(section);
        } else {
            // Return detail with filtered parts
            return mapToDetailResponse(section, partNumbers, shouldIncludeAnswers);
        }
    }
    
    /**
     * Map FlyerSection entity to overview response.
     */
    private FlyerSectionOverviewResponse mapToOverviewResponse(FlyerSection section) {
        return FlyerSectionOverviewResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .partCount(section.getPartCount())
                .isStandalone(section.getTest() == null)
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
