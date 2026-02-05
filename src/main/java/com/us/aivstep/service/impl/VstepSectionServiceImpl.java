package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.vstep.CreateVstepSectionRequest;
import com.us.aivstep.dto.vstep.CreateVstepSectionResponse;
import com.us.aivstep.dto.vstep.ListeningPartDetailResponse;
import com.us.aivstep.dto.vstep.MultipleChoiceQuestionDetailResponse;
import com.us.aivstep.dto.vstep.ReadingPartDetailResponse;
import com.us.aivstep.dto.vstep.SpeakingPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateVstepSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.dto.vstep.VstepSectionOverviewResponse;
import com.us.aivstep.dto.vstep.WritingPartDetailResponse;
import com.us.aivstep.entity.Test;
import com.us.aivstep.entity.VstepListeningPart;
import com.us.aivstep.entity.VstepReadingPart;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepSpeakingPart;
import com.us.aivstep.entity.VstepWritingPart;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.VstepListeningPartRepository;
import com.us.aivstep.repository.VstepListeningPartTranscriptRepository;
import com.us.aivstep.repository.VstepReadingPartRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepSpeakingPartRepository;
import com.us.aivstep.repository.VstepWritingPartRepository;
import com.us.aivstep.entity.VstepListeningPartTranscript;
import com.us.aivstep.service.VstepSectionService;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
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
 * Implementation of VstepSectionService.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VstepSectionServiceImpl implements VstepSectionService {
    
    private final VstepSectionRepository vstepSectionRepository;
    private final TestRepository testRepository;
    private final VstepListeningPartRepository listeningPartRepository;
    private final VstepListeningPartTranscriptRepository transcriptRepository;
    private final VstepReadingPartRepository readingPartRepository;
    private final VstepWritingPartRepository writingPartRepository;
    private final VstepSpeakingPartRepository speakingPartRepository;
    private final com.us.aivstep.repository.VstepSectionHistoryRepository sectionHistoryRepository;
    
    @Override
    @Transactional
    public CreateVstepSectionResponse createVstepSection(CreateVstepSectionRequest request) {
        log.info("Creating VSTEP section with skill: {}", request.getSkill());
        
        // Build section entity
        VstepSection.VstepSectionBuilder sectionBuilder = VstepSection.builder()
                .skill(request.getSkill())
                .durationMinutes(request.getDurationMinutes())
                .name(request.getName());
        
        // Attach to test if testId is provided
        if (request.getTestId() != null) {
            Test test = testRepository.findById(request.getTestId())
                    .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.TEST_NOT_FOUND));
            sectionBuilder.test(test);
        }
        
        VstepSection section = sectionBuilder.build();
        VstepSection savedSection = vstepSectionRepository.save(section);
        
        log.info("Created VSTEP section with ID: {}", savedSection.getId());
        
        return CreateVstepSectionResponse.builder()
                .message(Message.SECTION_CREATE_SUCCESS)
                .section(mapToDetailResponseWithoutParts(savedSection))
                .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public VstepSectionListResponse getAllVstepSections(
            EVstepSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable,
            Long userId
    ) {
        log.info("Getting VSTEP sections - skill: {}, testId: {}, standalone: {}, page: {}, size: {}",
                skill, testId, standalone, pageable.getPageNumber(), pageable.getPageSize());
        
        // Build specification with filters
        Specification<VstepSection> spec = (root, query, cb) -> {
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
        
        Page<VstepSection> sectionsPage = vstepSectionRepository.findAll(spec, pageable);
        
        List<VstepSectionOverviewResponse> sections = sectionsPage.getContent().stream()
                .map(section -> mapToOverviewResponse(section, userId))
                .toList();
        
        return VstepSectionListResponse.builder()
            .items(sections)
            .currentPage(pageable.getPageNumber())
            .pageSize(pageable.getPageSize())
            .totalItems(sectionsPage.getTotalElements())
            .totalPages(sectionsPage.getTotalPages())
            .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public VstepSectionDetailResponse getVstepSectionById(Long id, Long userId) {
        log.info("Getting VSTEP section by ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        // Return basic section info with user histories (similar to VstepTest)
        return mapToOverviewDetailResponse(section, userId);
    }
    
    @Override
    @Transactional
    public VstepSectionDetailResponse updateVstepSection(Long id, UpdateVstepSectionRequest request) {
        log.info("Updating VSTEP section with ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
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
            // We check name != null to ensure this is an intentional update
            section.setTest(null);
        }
        
        VstepSection updatedSection = vstepSectionRepository.save(section);
        
        log.info("Updated VSTEP section with ID: {}", id);
        
        return mapToDetailResponseWithoutParts(updatedSection);
    }
    
    @Override
    @Transactional
    public void deleteVstepSection(Long id) {
        log.info("Deleting VSTEP section with ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        // Soft delete by setting test to null (orphan it)
        section.setTest(null);
        vstepSectionRepository.save(section);
        
        // Or hard delete
        vstepSectionRepository.delete(section);
        
        log.info("Deleted VSTEP section with ID: {}", id);
    }
    
    /**
     * Map VstepSection entity to overview response.
     */
    private VstepSectionOverviewResponse mapToOverviewResponse(VstepSection section, Long userId) {
        VstepSectionOverviewResponse.VstepSectionOverviewResponseBuilder builder = 
            VstepSectionOverviewResponse.builder()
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
        if (userId != null) {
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
        } else {
            log.debug("userId is null, skipping progress tracking for sectionId={}", section.getId());
        }
        
        return builder.build();
    }
    
    /**
     * Map VstepSection entity to detail response without parts (for create/update).
     */
    private VstepSectionDetailResponse mapToDetailResponseWithoutParts(VstepSection section) {
        return VstepSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .parts(null)
                .totalParts(0)
                .totalQuestions(0)
                .build();
    }
    
    /**
     * Map VstepSection entity to detail response with basic info and user histories.
     * Similar to VstepTest getById - returns section overview + user attempt history.
     *
     * @param section the section entity
     * @param userId user ID for fetching history
     * @return detail response with user histories but without parts
     */
    private VstepSectionDetailResponse mapToOverviewDetailResponse(VstepSection section, Long userId) {
        // Count total parts and questions for this section
        int totalParts = 0;
        long totalQuestions = 0;
        
        switch (section.getSkill()) {
            case L -> {
                var listeningParts = listeningPartRepository.findBySectionId(section.getId());
                totalParts = listeningParts.size();
                for (var part : listeningParts) {
                    totalQuestions += part.getQuestions() != null ? part.getQuestions().size() : 0;
                }
            }
            case R -> {
                var readingParts = readingPartRepository.findBySectionId(section.getId());
                totalParts = readingParts.size();
                for (var part : readingParts) {
                    totalQuestions += part.getQuestions() != null ? part.getQuestions().size() : 0;
                }
            }
            case W -> {
                var writingParts = writingPartRepository.findBySectionId(section.getId());
                totalParts = writingParts.size();
                totalQuestions = totalParts; // Each writing part counts as 1 question
            }
            case S -> {
                var speakingParts = speakingPartRepository.findBySectionId(section.getId());
                totalParts = speakingParts.size();
                totalQuestions = totalParts; // Each speaking part counts as 1 question
            }
        }
        
        VstepSectionDetailResponse.VstepSectionDetailResponseBuilder builder = VstepSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .parts(null)  // No parts in overview mode
                .totalParts(totalParts)
                .totalQuestions((int) totalQuestions)
                .attemptCount(section.getAttemptCount());
        
        // Add user histories if userId is provided
        if (userId != null) {
            List<com.us.aivstep.entity.VstepSectionHistory> histories = sectionHistoryRepository
                .findByUserIdAndSectionIdAndStatusOrderByEndTimeDesc(
                    userId, section.getId(), com.us.aivstep.enums.vstep.ETestStatus.COMPLETED);
            
            List<com.us.aivstep.dto.vstep.SectionHistorySummary> historySummaries = histories.stream()
                .map(history -> com.us.aivstep.dto.vstep.SectionHistorySummary.builder()
                    .id(history.getId())
                    .startTime(history.getStartTime())
                    .endTime(history.getEndTime())
                    .score(history.getScore())
                    .status(history.getStatus())
                    .build())
                .collect(java.util.stream.Collectors.toList());
            
            builder.userHistories(historySummaries);
        }
        
        return builder.build();
    }
    
    /**
     * Map VstepSection entity to detail response with part filtering.
     *
     * @param section the section entity
     * @param partNumbers list of part numbers to include
     * @param includeAnswers whether to include answers in questions
     * @return detail response with filtered parts
     */
    private VstepSectionDetailResponse mapToDetailResponse(
            VstepSection section, 
            List<Integer> partNumbers, 
            boolean includeAnswers,
            Long userId) {
        // Only fetch parts that match the section's skill type
        EVstepSkill skill = section.getSkill();
        
        List<VstepSectionDetailResponse.PartDetail> parts = new ArrayList<>();
        int totalQuestions = 0;
        
        // Fetch and map parts based on section skill
        switch (skill) {
            case L -> {
                List<VstepListeningPart> listeningParts = listeningPartRepository
                        .findBySectionId(section.getId()).stream()
                        .filter(part -> partNumbers.contains(
                                part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : -1))
                        .toList();
                
                // Collect all paragraph IDs for batch fetching
                List<Long> paragraphIds = new ArrayList<>();
                for (VstepListeningPart part : listeningParts) {
                    if (part.getParagraph1() != null) paragraphIds.add(part.getParagraph1());
                    if (part.getParagraph2() != null) paragraphIds.add(part.getParagraph2());
                    if (part.getParagraph3() != null) paragraphIds.add(part.getParagraph3());
                }
                
                // Fetch all transcripts at once
                Map<Long, String> transcriptMap = new HashMap<>();
                if (!paragraphIds.isEmpty()) {
                    transcriptRepository.findAllByIdIn(paragraphIds).forEach(
                        transcript -> transcriptMap.put(transcript.getId(), transcript.getTopic())
                    );
                }
                
                for (VstepListeningPart part : listeningParts) {
                    List<MultipleChoiceQuestionDetailResponse> questionDtos = null;
                    if (part.getQuestions() != null && !part.getQuestions().isEmpty()) {
                        questionDtos = part.getQuestions().stream()
                                .map(MultipleChoiceQuestionDetailResponse::fromEntity)
                                .collect(Collectors.toList());
                        
                        if (!includeAnswers) {
                            removeAnswersFromQuestions(questionDtos);
                        }
                        totalQuestions += questionDtos.size();
                    }
                    
                    // Build topics from transcript map
                    StringBuilder topicsBuilder = new StringBuilder();
                    if (part.getParagraph1() != null && transcriptMap.containsKey(part.getParagraph1())) {
                        topicsBuilder.append(transcriptMap.get(part.getParagraph1()));
                    }
                    if (part.getParagraph2() != null && transcriptMap.containsKey(part.getParagraph2())) {
                        if (topicsBuilder.length() > 0) topicsBuilder.append(", ");
                        topicsBuilder.append(transcriptMap.get(part.getParagraph2()));
                    }
                    if (part.getParagraph3() != null && transcriptMap.containsKey(part.getParagraph3())) {
                        if (topicsBuilder.length() > 0) topicsBuilder.append(", ");
                        topicsBuilder.append(transcriptMap.get(part.getParagraph3()));
                    }
                    String topics = topicsBuilder.toString();
                    
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                            .id(part.getId())
                            .sectionId(section.getId())
                            .sectionSkill(skill.name())
                            .partNumber(part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : null)
                            .audio(part.getAudioUrl())
                            .transcript(part.getTranscript())
                            .topics(topics.isEmpty() ? null : topics)
                            .questionCount(part.getQuestions() != null ? part.getQuestions().size() : 0)
                            .questions(questionDtos)
                            .build());
                }
            }
            case R -> {
                List<VstepReadingPart> readingParts = readingPartRepository
                        .findBySectionId(section.getId()).stream()
                        .filter(part -> partNumbers.contains(
                                part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : -1))
                        .toList();
                
                for (VstepReadingPart part : readingParts) {
                    List<MultipleChoiceQuestionDetailResponse> questionDtos = null;
                    if (part.getQuestions() != null && !part.getQuestions().isEmpty()) {
                        questionDtos = part.getQuestions().stream()
                                .map(MultipleChoiceQuestionDetailResponse::fromEntity)
                                .collect(Collectors.toList());
                        
                        if (!includeAnswers) {
                            removeAnswersFromQuestions(questionDtos);
                        }
                        totalQuestions += questionDtos.size();
                    }
                    
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                            .id(part.getId())
                            .sectionId(section.getId())
                            .sectionSkill(skill.name())
                            .partNumber(part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : null)
                            .topic(part.getTopic())
                            .passage(part.getPassage())
                            .questionCount(part.getQuestions() != null ? part.getQuestions().size() : 0)
                            .questions(questionDtos)
                            .build());
                }
            }
            case W -> {
                List<VstepWritingPart> writingParts = writingPartRepository
                        .findBySectionId(section.getId()).stream()
                        .filter(part -> partNumbers.contains(
                                part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : -1))
                        .toList();
                
                for (VstepWritingPart part : writingParts) {
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                            .id(part.getId())
                            .sectionId(section.getId())
                            .sectionSkill(skill.name())
                            .partNumber(part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : null)
                            .description(part.getDescription())
                            .sample(part.getSample())
                            .questionCount(1)
                            .build());
                }
            }
            case S -> {
                List<VstepSpeakingPart> speakingParts = speakingPartRepository
                        .findBySectionId(section.getId()).stream()
                        .filter(part -> partNumbers.contains(
                                part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : -1))
                        .toList();
                
                for (VstepSpeakingPart part : speakingParts) {
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                            .id(part.getId())
                            .sectionId(section.getId())
                            .sectionSkill(skill.name())
                            .partNumber(part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : null)
                            .name(part.getName())
                            .description(part.getDescription())
                            .audioSampleUrl(part.getAudioSampleUrl())
                            .transcriptSample(part.getTranscriptSample())
                            .questionCount(1)
                            .build());
                }
            }
            default -> {
                throw new IllegalArgumentException("Unsupported skill type: " + skill);
            }
        }
        
        VstepSectionDetailResponse.VstepSectionDetailResponseBuilder builder = VstepSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .parts(parts)
                .totalParts(parts.size())
                .totalQuestions(totalQuestions)
                .attemptCount(section.getAttemptCount());
        
        // Add user histories if userId is provided
        if (userId != null) {
            List<com.us.aivstep.entity.VstepSectionHistory> histories = sectionHistoryRepository
                .findByUserIdAndSectionIdAndStatusOrderByEndTimeDesc(
                    userId, section.getId(), com.us.aivstep.enums.vstep.ETestStatus.COMPLETED);
            
            List<com.us.aivstep.dto.vstep.SectionHistorySummary> historySummaries = histories.stream()
                .map(history -> com.us.aivstep.dto.vstep.SectionHistorySummary.builder()
                    .id(history.getId())
                    .startTime(history.getStartTime())
                    .endTime(history.getEndTime())
                    .score(history.getScore())
                    .status(history.getStatus())
                    .build())
                .collect(java.util.stream.Collectors.toList());
            
            builder.userHistories(historySummaries);
        }
        
        return builder.build();
    }
    
    /**
     * Get all part numbers for a section based on its skill type.
     */
    private List<Integer> getAllPartNumbers(VstepSection section) {
        List<Integer> allPartNumbers = new ArrayList<>();
        
        switch (section.getSkill()) {
            case L -> {
                List<VstepListeningPart> parts = listeningPartRepository.findBySectionId(section.getId());
                for (int i = 0; i < parts.size(); i++) {
                    allPartNumbers.add(i + 1);
                }
            }
            case R -> {
                List<VstepReadingPart> parts = readingPartRepository.findBySectionId(section.getId());
                for (int i = 0; i < parts.size(); i++) {
                    allPartNumbers.add(i + 1);
                }
            }
            case W -> {
                List<VstepWritingPart> parts = writingPartRepository.findBySectionId(section.getId());
                for (int i = 0; i < parts.size(); i++) {
                    allPartNumbers.add(i + 1);
                }
            }
            case S -> {
                List<VstepSpeakingPart> parts = speakingPartRepository.findBySectionId(section.getId());
                for (int i = 0; i < parts.size(); i++) {
                    allPartNumbers.add(i + 1);
                }
            }
            default -> throw new IllegalArgumentException("Unsupported skill type: " + section.getSkill());
        }
        
        return allPartNumbers;
    }
    
    /**
     * Remove answers from questions (for practice mode).
     */
    private void removeAnswersFromQuestions(List<MultipleChoiceQuestionDetailResponse> questions) {
        if (questions != null) {
            questions.forEach(question -> {
                question.setCorrectAnswer(null);
                question.setExplanation(null);
            });
        }
    }
}
