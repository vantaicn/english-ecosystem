package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeHistoryItem;
import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeHistoryResponse;
import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeResultResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerListeningPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerReadingWritingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSpeakingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerListeningPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerListeningPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerReadingWritingPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerReadingWritingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSpeakingPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSpeakingPracticeResponse;
import com.us.aivstep.entity.FlyerListeningPart;
import com.us.aivstep.entity.FlyerPartAnswer;
import com.us.aivstep.entity.FlyerQuestion;
import com.us.aivstep.entity.FlyerReadingWritingPart;
import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.entity.FlyerSectionHistory;
import com.us.aivstep.entity.FlyerSpeakingPart;
import com.us.aivstep.entity.FullFlyerTestHistory;
import com.us.aivstep.entity.User;
import com.us.aivstep.entity.UserFlyerPartAnswer;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.FlyerListeningPartRepository;
import com.us.aivstep.repository.FlyerPartAnswerRepository;
import com.us.aivstep.repository.FlyerQuestionRepository;
import com.us.aivstep.repository.FlyerReadingWritingPartRepository;
import com.us.aivstep.repository.FlyerSectionHistoryRepository;
import com.us.aivstep.repository.FlyerSectionRepository;
import com.us.aivstep.repository.FlyerSpeakingPartRepository;
import com.us.aivstep.repository.FullFlyerTestHistoryRepository;
import com.us.aivstep.repository.UserFlyerPartAnswerRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.FlyerSectionPracticeService;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.ArrayList;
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
 * Implementation of FlyerSectionPracticeService.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class FlyerSectionPracticeServiceImpl implements FlyerSectionPracticeService {

    private final FlyerSectionRepository sectionRepository;
    private final FlyerSectionHistoryRepository sectionHistoryRepository;
    private final FullFlyerTestHistoryRepository fullTestHistoryRepository;
    private final UserRepository userRepository;
    private final UserFlyerPartAnswerRepository partAnswerRepository;
    private final FlyerQuestionRepository questionRepository;
    private final FlyerPartAnswerRepository flyerAnswerRepository;
    private final FlyerListeningPartRepository listeningPartRepository;
    private final FlyerReadingWritingPartRepository readingWritingPartRepository;
    private final FlyerSpeakingPartRepository speakingPartRepository;
    private final ObjectMapper objectMapper;

    @Override
    @Transactional
    public StartFlyerSectionPracticeResponse startPractice(
            StartFlyerSectionPracticeRequest request, Long userId) {
        
        log.info("Starting Flyer section practice: sectionId={}, userId={}", 
            request.getSectionId(), userId);
        
        // Validate user
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Validate section
        FlyerSection section = sectionRepository.findById(request.getSectionId())
            .orElseThrow(() -> new ResourceNotFoundException("Section not found"));
        
        // Validate full test history if provided
        FullFlyerTestHistory fullTestHistory = null;
        
        if (request.getFullTestHistoryId() != null) {
            fullTestHistory = fullTestHistoryRepository.findById(request.getFullTestHistoryId())
                .orElseThrow(() -> new ResourceNotFoundException(
                    "Full test history not found"));
            
            if (!fullTestHistory.getUser().getId().equals(userId)) {
                throw new IllegalStateException("Full test history does not belong to this user");
            }
            
            if (fullTestHistory.getStatus() != ETestStatus.IN_PROGRESS) {
                throw new IllegalStateException("Full test is not in progress");
            }
            
            if (section.getTest() == null
                || !section.getTest().getId().equals(fullTestHistory.getTest().getId())) {
                throw new IllegalStateException(
                    "Section does not belong to the test of this full test history");
            }
        }
        
        // Create section history
        FlyerSectionHistory history = FlyerSectionHistory.builder()
            .user(user)
            .section(section)
            .fullTestHistory(fullTestHistory)
            .startTime(LocalDateTime.now())
            .status(ETestStatus.IN_PROGRESS)
            .build();
        
        history = sectionHistoryRepository.save(history);
        
        // Build parts with questions
        List<StartFlyerSectionPracticeResponse.PartSummary> parts = 
            buildPartSummaries(section, request.getPartNumbers());
        
        return StartFlyerSectionPracticeResponse.builder()
            .historyId(history.getId())
            .sectionId(section.getId())
            .sectionName(section.getName())
            .skill(section.getSkill())
            .startTime(history.getStartTime())
            .durationMinutes(section.getDurationMinutes())
            .parts(parts)
            .build();
    }

    @Override
    @Transactional
    public StartFlyerListeningPracticeResponse startListeningPractice(
            StartFlyerSectionPracticeRequest request, Long userId) {
        
        log.info("Starting Flyer Listening practice: sectionId={}, userId={}", 
            request.getSectionId(), userId);
        
        FlyerSectionHistory history = createSectionHistory(request, userId);
        FlyerSection section = history.getSection();
        
        // Validate skill
        if (section.getSkill() != EFlyerSkill.L) {
            throw new IllegalArgumentException("Section is not a Listening section");
        }
        
        // Build listening parts
        List<FlyerListeningPart> parts = listeningPartRepository.findBySectionId(section.getId());
        List<StartFlyerListeningPracticeResponse.ListeningPart> listeningParts = parts.stream()
            .filter(part -> shouldIncludePart(part.getPartNumber(), request.getPartNumbers()))
            .map(this::buildListeningPart)
            .collect(Collectors.toList());
        
        return StartFlyerListeningPracticeResponse.builder()
            .historyId(history.getId())
            .sectionId(section.getId())
            .sectionName(section.getName())
            .skill(section.getSkill())
            .startTime(history.getStartTime())
            .durationMinutes(section.getDurationMinutes())
            .parts(listeningParts)
            .build();
    }

    @Override
    @Transactional
    public StartFlyerReadingWritingPracticeResponse startReadingWritingPractice(
            StartFlyerSectionPracticeRequest request, Long userId) {
        
        log.info("Starting Flyer Reading & Writing practice: sectionId={}, userId={}", 
            request.getSectionId(), userId);
        
        FlyerSectionHistory history = createSectionHistory(request, userId);
        FlyerSection section = history.getSection();
        
        // Validate skill
        if (section.getSkill() != EFlyerSkill.RW) {
            throw new IllegalArgumentException("Section is not a Reading & Writing section");
        }
        
        // Build reading & writing parts
        List<FlyerReadingWritingPart> parts = readingWritingPartRepository.findBySectionId(section.getId());
        List<StartFlyerReadingWritingPracticeResponse.ReadingWritingPart> rwParts = parts.stream()
            .filter(part -> shouldIncludePart(part.getPartNumber(), request.getPartNumbers()))
            .map(this::buildReadingWritingPart)
            .collect(Collectors.toList());
        
        return StartFlyerReadingWritingPracticeResponse.builder()
            .historyId(history.getId())
            .sectionId(section.getId())
            .sectionName(section.getName())
            .skill(section.getSkill())
            .startTime(history.getStartTime())
            .durationMinutes(section.getDurationMinutes())
            .parts(rwParts)
            .build();
    }

    @Override
    @Transactional
    public StartFlyerSpeakingPracticeResponse startSpeakingPractice(
            StartFlyerSectionPracticeRequest request, Long userId) {
        
        log.info("Starting Flyer Speaking practice: sectionId={}, userId={}", 
            request.getSectionId(), userId);
        
        FlyerSectionHistory history = createSectionHistory(request, userId);
        FlyerSection section = history.getSection();
        
        // Validate skill
        if (section.getSkill() != EFlyerSkill.S) {
            throw new IllegalArgumentException("Section is not a Speaking section");
        }
        
        // Build speaking parts
        List<FlyerSpeakingPart> parts = speakingPartRepository.findBySectionId(section.getId());
        List<StartFlyerSpeakingPracticeResponse.SpeakingPart> speakingParts = parts.stream()
            .filter(part -> shouldIncludePart(part.getPartNumber(), request.getPartNumbers()))
            .map(this::buildSpeakingPart)
            .collect(Collectors.toList());
        
        return StartFlyerSpeakingPracticeResponse.builder()
            .historyId(history.getId())
            .sectionId(section.getId())
            .sectionName(section.getName())
            .skill(section.getSkill())
            .startTime(history.getStartTime())
            .durationMinutes(section.getDurationMinutes())
            .parts(speakingParts)
            .build();
    }

    @Override
    @Transactional
    public SubmitFlyerSectionPracticeResponse submitPractice(
            Long historyId, 
            SubmitFlyerSectionPracticeRequest request, 
            Long userId) {
        
        FlyerSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to submit this session");
        }
        
        if (history.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Practice session is not in progress");
        }
        
        FlyerSection section = history.getSection();
        EFlyerSkill skill = section.getSkill();
        
        // Process answers based on skill type
        List<SubmitFlyerSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
        double totalScore = 0.0;
        int scoredParts = 0;
        
        for (SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
            SubmitFlyerSectionPracticeResponse.PartResult result;
            
            if (skill == EFlyerSkill.L) {
                // Listening - different grading based on part type
                result = scoreListeningPart(history, partAnswer);
            } else if (skill == EFlyerSkill.RW) {
                // Reading/Writing - different grading based on part type
                result = scoreReadingWritingPart(history, partAnswer);
            } else {
                // Speaking - store audio without grading
                result = storeSpeakingPart(history, partAnswer);
            }
            
            partResults.add(result);
            
            if (result.getScore() != null) {
                totalScore += result.getScore();
                scoredParts++;
            }
        }
        
        // Calculate overall score
        Double overallScore = scoredParts > 0 ? totalScore / scoredParts : null;
        
        // Update history
        history.setEndTime(request.getSubmitTime());
        history.setStatus(ETestStatus.COMPLETED);
        if (overallScore != null) {
            history.setScore(BigDecimal.valueOf(overallScore).setScale(2, RoundingMode.HALF_UP));
        }
        sectionHistoryRepository.save(history);
        
        // Check if full test is completed
        Boolean fullTestCompleted = checkFullTestCompletion(history);
        
        return SubmitFlyerSectionPracticeResponse.builder()
            .historyId(history.getId())
            .status(history.getStatus().name())
            .submitTime(request.getSubmitTime())
            .overallScore(overallScore)
            .partResults(partResults)
            .reviewAvailable(true)
            .fullTestCompleted(fullTestCompleted)
            .build();
    }

    @Override
    @Transactional
    public SubmitFlyerListeningPracticeResponse submitListeningPractice(
            Long historyId,
            SubmitFlyerListeningPracticeRequest request,
            Long userId) {
        
        // Convert to old format for reuse
        SubmitFlyerSectionPracticeRequest oldRequest = convertListeningRequest(request);
        SubmitFlyerSectionPracticeResponse oldResponse = submitPractice(historyId, oldRequest, userId);
        
        // Map to new response
        List<SubmitFlyerListeningPracticeResponse.ListeningPartResult> listeningPartResults = 
            oldResponse.getPartResults().stream()
                .map(pr -> SubmitFlyerListeningPracticeResponse.ListeningPartResult.builder()
                    .partNumber(pr.getPartNumber())
                    .partId(pr.getPartId())
                    .correctCount(pr.getCorrectCount())
                    .totalQuestions(pr.getTotalQuestions())
                    .score(pr.getScore())
                    .scored(pr.getScored())
                    .build())
                .collect(Collectors.toList());
        
        return SubmitFlyerListeningPracticeResponse.builder()
            .historyId(oldResponse.getHistoryId())
            .status(oldResponse.getStatus())
            .submitTime(oldResponse.getSubmitTime())
            .overallScore(oldResponse.getOverallScore())
            .partResults(listeningPartResults)
            .reviewAvailable(oldResponse.getReviewAvailable())
            .fullTestCompleted(oldResponse.getFullTestCompleted())
            .build();
    }

    @Override
    @Transactional
    public SubmitFlyerReadingWritingPracticeResponse submitReadingWritingPractice(
            Long historyId,
            SubmitFlyerReadingWritingPracticeRequest request,
            Long userId) {
        
        // Convert to old format for reuse
        SubmitFlyerSectionPracticeRequest oldRequest = convertReadingWritingRequest(request);
        SubmitFlyerSectionPracticeResponse oldResponse = submitPractice(historyId, oldRequest, userId);
        
        // Map to new response
        List<SubmitFlyerReadingWritingPracticeResponse.ReadingWritingPartResult> rwPartResults = 
            oldResponse.getPartResults().stream()
                .map(pr -> SubmitFlyerReadingWritingPracticeResponse.ReadingWritingPartResult.builder()
                    .partNumber(pr.getPartNumber())
                    .partId(pr.getPartId())
                    .correctCount(pr.getCorrectCount())
                    .totalQuestions(pr.getTotalQuestions())
                    .score(pr.getScore())
                    .scored(pr.getScored())
                    .build())
                .collect(Collectors.toList());
        
        // Map writing-specific fields if present
        List<SubmitFlyerReadingWritingPracticeResponse.WritingTaskResult> writingTaskResults = null;
        if (oldResponse.getWritingTaskResults() != null) {
            writingTaskResults = oldResponse.getWritingTaskResults().stream()
                .map(wtr -> SubmitFlyerReadingWritingPracticeResponse.WritingTaskResult.builder()
                    .taskType(wtr.getTaskType())
                    .wordCount(wtr.getWordCount())
                    .detailedScores(wtr.getDetailedScores() != null ? 
                        wtr.getDetailedScores().entrySet().stream()
                            .collect(Collectors.toMap(
                                Map.Entry::getKey,
                                e -> SubmitFlyerReadingWritingPracticeResponse.ScoreDetail.builder()
                                    .score(e.getValue().getScore())
                                    .comment(e.getValue().getComment())
                                    .build()
                            )) : null)
                    .finalScore(wtr.getFinalScore())
                    .weightedScore(wtr.getWeightedScore())
                    .weight(wtr.getWeight())
                    .bandLevel(wtr.getBandLevel())
                    .strengths(wtr.getStrengths())
                    .improvements(wtr.getImprovements())
                    .advice(wtr.getAdvice())
                    .build())
                .collect(Collectors.toList());
        }
        
        return SubmitFlyerReadingWritingPracticeResponse.builder()
            .historyId(oldResponse.getHistoryId())
            .status(oldResponse.getStatus())
            .submitTime(oldResponse.getSubmitTime())
            .overallScore(oldResponse.getOverallScore())
            .partResults(rwPartResults)
            .reviewAvailable(oldResponse.getReviewAvailable())
            .fullTestCompleted(oldResponse.getFullTestCompleted())
            .writingTaskResults(writingTaskResults)
            .writingBandLevel(oldResponse.getWritingBandLevel())
            .writingOverallScore(oldResponse.getWritingOverallScore())
            .build();
    }

    @Override
    @Transactional
    public SubmitFlyerSpeakingPracticeResponse submitSpeakingPractice(
            Long historyId,
            SubmitFlyerSpeakingPracticeRequest request,
            Long userId) {
        
        // Convert to old format for reuse
        SubmitFlyerSectionPracticeRequest oldRequest = convertSpeakingRequest(request);
        SubmitFlyerSectionPracticeResponse oldResponse = submitPractice(historyId, oldRequest, userId);
        
        // Map to new response
        List<SubmitFlyerSpeakingPracticeResponse.SpeakingPartResult> speakingPartResults = 
            oldResponse.getPartResults().stream()
                .map(pr -> SubmitFlyerSpeakingPracticeResponse.SpeakingPartResult.builder()
                    .partNumber(pr.getPartNumber())
                    .partId(pr.getPartId())
                    .correctCount(pr.getCorrectCount())
                    .totalQuestions(pr.getTotalQuestions())
                    .score(pr.getScore())
                    .scored(pr.getScored())
                    .build())
                .collect(Collectors.toList());
        
        // Map speaking-specific fields if present
        Map<String, SubmitFlyerSpeakingPracticeResponse.SpeakingOverallScore> speakingOverallScores = null;
        if (oldResponse.getSpeakingOverallScores() != null) {
            speakingOverallScores = oldResponse.getSpeakingOverallScores().entrySet().stream()
                .collect(Collectors.toMap(
                    Map.Entry::getKey,
                    e -> SubmitFlyerSpeakingPracticeResponse.SpeakingOverallScore.builder()
                        .score(e.getValue().getScore())
                        .comment(e.getValue().getComment())
                        .build()
                ));
        }
        
        List<SubmitFlyerSpeakingPracticeResponse.SpeakingPartObservation> speakingPartObservations = null;
        if (oldResponse.getSpeakingPartObservations() != null) {
            speakingPartObservations = oldResponse.getSpeakingPartObservations().stream()
                .map(spo -> SubmitFlyerSpeakingPracticeResponse.SpeakingPartObservation.builder()
                    .part(spo.getPart())
                    .keyObservations(spo.getKeyObservations())
                    .build())
                .collect(Collectors.toList());
        }
        
        return SubmitFlyerSpeakingPracticeResponse.builder()
            .historyId(oldResponse.getHistoryId())
            .status(oldResponse.getStatus())
            .submitTime(oldResponse.getSubmitTime())
            .overallScore(oldResponse.getOverallScore())
            .partResults(speakingPartResults)
            .reviewAvailable(oldResponse.getReviewAvailable())
            .fullTestCompleted(oldResponse.getFullTestCompleted())
            .speakingOverallScores(speakingOverallScores)
            .speakingPartObservations(speakingPartObservations)
            .bandLevel(oldResponse.getBandLevel())
            .strengths(oldResponse.getStrengths())
            .speakingErrors(oldResponse.getSpeakingErrors())
            .improvements(oldResponse.getImprovements())
            .build();
    }

    @Override
    @Transactional(readOnly = true)
    public FlyerSectionPracticeResultResponse getDetailedResults(Long historyId, Long userId) {
        FlyerSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice history not found"));
        
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to view this result");
        }
        
        FlyerSection section = history.getSection();
        EFlyerSkill skill = section.getSkill();
        
        // Get user answers
        List<UserFlyerPartAnswer> userAnswers = partAnswerRepository.findBySectionHistoryId(historyId);
        
        // Build detailed results based on skill type
        List<FlyerSectionPracticeResultResponse.PartResultDetail> partResults = new ArrayList<>();
        
        for (UserFlyerPartAnswer userAnswer : userAnswers) {
            FlyerSectionPracticeResultResponse.PartResultDetail detail = null;
            
            switch (skill) {
                case L -> detail = buildListeningPartResult(userAnswer);
                case RW -> detail = buildReadingWritingPartResult(userAnswer);
                case S -> detail = buildSpeakingPartResult(userAnswer);
            }
            
            if (detail != null) {
                partResults.add(detail);
            }
        }
        
        return FlyerSectionPracticeResultResponse.builder()
            .historyId(history.getId())
            .sectionId(section.getId())
            .sectionName(section.getName())
            .skill(section.getSkill())
            .startTime(history.getStartTime())
            .endTime(history.getEndTime())
            .overallScore(history.getScore() != null ? history.getScore().doubleValue() : null)
            .review(history.getReview())
            .status(history.getStatus().name())
            .partResults(partResults)
            .build();
    }

    @Override
    @Transactional
    public void cancelPractice(Long historyId, Long userId) {
        FlyerSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to cancel this session");
        }
        
        if (history.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Only in-progress sessions can be cancelled");
        }
        
        history.setStatus(ETestStatus.CANCELLED);
        history.setEndTime(LocalDateTime.now());
        sectionHistoryRepository.save(history);
        
        log.info("Cancelled Flyer practice session: historyId={}", historyId);
    }

    @Override
    @Transactional(readOnly = true)
    public FlyerSectionPracticeHistoryResponse getPracticeHistory(
            Long userId, Long sectionId, int page, int size) {
        
        Pageable pageable = PageRequest.of(page, size);
        Page<FlyerSectionHistory> historyPage;
        
        if (sectionId != null) {
            historyPage = sectionHistoryRepository.findByUserIdAndSectionIdOrderByStartTimeDesc(
                userId, sectionId, pageable);
        } else {
            historyPage = sectionHistoryRepository.findByUserIdOrderByStartTimeDesc(userId, pageable);
        }
        
        List<FlyerSectionPracticeHistoryItem> items = historyPage.getContent().stream()
            .map(this::mapToHistoryItem)
            .collect(Collectors.toList());
        
        return FlyerSectionPracticeHistoryResponse.builder()
            .items(items)
            .currentPage(page)
            .totalPages(historyPage.getTotalPages())
            .totalItems(historyPage.getTotalElements())
            .hasNext(historyPage.hasNext())
            .hasPrevious(historyPage.hasPrevious())
            .build();
    }

    // =====================================
    // Private helper methods
    // =====================================

    private List<StartFlyerSectionPracticeResponse.PartSummary> buildPartSummaries(
            FlyerSection section, List<Integer> partNumbers) {
        
        List<StartFlyerSectionPracticeResponse.PartSummary> summaries = new ArrayList<>();
        EFlyerSkill skill = section.getSkill();
        
        switch (skill) {
            case L -> {
                List<FlyerListeningPart> parts = listeningPartRepository.findBySectionId(section.getId());
                for (FlyerListeningPart part : parts) {
                    if (shouldIncludePart(part.getPartNumber(), partNumbers)) {
                        summaries.add(buildListeningPartSummary(part));
                    }
                }
            }
            case RW -> {
                List<FlyerReadingWritingPart> parts = 
                    readingWritingPartRepository.findBySectionId(section.getId());
                for (FlyerReadingWritingPart part : parts) {
                    if (shouldIncludePart(part.getPartNumber(), partNumbers)) {
                        summaries.add(buildReadingWritingPartSummary(part));
                    }
                }
            }
            case S -> {
                List<FlyerSpeakingPart> parts = speakingPartRepository.findBySectionId(section.getId());
                for (FlyerSpeakingPart part : parts) {
                    if (shouldIncludePart(part.getPartNumber(), partNumbers)) {
                        summaries.add(buildSpeakingPartSummary(part));
                    }
                }
            }
            default -> {
                throw new IllegalArgumentException("Invalid skill: " + skill);
            }
        }
        
        return summaries;
    }

    private boolean shouldIncludePart(String partNumber, List<Integer> partNumbers) {
        if (partNumbers == null || partNumbers.isEmpty()) {
            return true;
        }
        try {
            int num = Integer.parseInt(partNumber);
            return partNumbers.contains(num);
        } catch (NumberFormatException e) {
            return true;
        }
    }

    private StartFlyerSectionPracticeResponse.PartSummary buildListeningPartSummary(
            FlyerListeningPart part) {
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
            part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
        
        String partNumber = part.getPartNumber();
        boolean isMatchingType = isMatchingTypePart(partNumber);
        
        // For Part 1, 3, 5 (matching type): get answers at part level with type filter
        List<StartFlyerSectionPracticeResponse.AnswerChoice> partAnswerChoices = null;
        if (isMatchingType) {
            List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
            partAnswerChoices = partAnswers.stream()
                .map(a -> StartFlyerSectionPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        }
        
        // Part 4 is MCQ - needs answer choices at question level
        // Part 1, 3, 5 are matching type - no answer choices at question level
        // Part 2 - no answer choices at question level
        boolean isMcqType = isMcqTypePart(partNumber);
        List<StartFlyerSectionPracticeResponse.QuestionDetail> questionDetails = 
            questions.stream()
                .map(q -> buildQuestionDetail(q, isMcqType))
                .collect(Collectors.toList());
        
        return StartFlyerSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .audioUrl(part.getAudioUrl())
            .content(part.getContent())
            .imageUrl(part.getImageUrl())
            .questions(questionDetails)
            .partAnswerChoices(partAnswerChoices)
            .build();
    }
    
    /**
     * Check if part is matching type (Part 1, 3, 5) which uses part-level answers.
     */
    private boolean isMatchingTypePart(String partNumber) {
        if (partNumber == null) {
            return false;
        }
        try {
            int num = Integer.parseInt(partNumber);
            return num == 1 || num == 3 || num == 5;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    /**
     * Check if part is MCQ type (Part 4) which needs answer choices at question level.
     */
    private boolean isMcqTypePart(String partNumber) {
        if (partNumber == null) {
            return false;
        }
        try {
            int num = Integer.parseInt(partNumber);
            return num == 4;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    private StartFlyerSectionPracticeResponse.PartSummary buildReadingWritingPartSummary(
            FlyerReadingWritingPart part) {
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
            part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
        
        String partNumber = part.getPartNumber();
        boolean isPoolAnswerType = isRwPoolAnswerTypePart(partNumber);  // Part 1, 2, 3
        boolean isMcqType = isRwMcqTypePart(partNumber);                // Part 4
        // Part 5, 6, 7 are text input - no answer choices needed
        
        // For Part 1, 2, 3: get answers at part level
        List<StartFlyerSectionPracticeResponse.AnswerChoice> partAnswerChoices = null;
        if (isPoolAnswerType) {
            List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
            partAnswerChoices = partAnswers.stream()
                .map(a -> StartFlyerSectionPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        }
        
        // Only Part 4 (MCQ) needs answer choices at question level
        List<StartFlyerSectionPracticeResponse.QuestionDetail> questionDetails = 
            questions.stream()
                .map(q -> buildQuestionDetail(q, isMcqType))
                .collect(Collectors.toList());
        
        return StartFlyerSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .content(part.getContent())
            .imageUrl(part.getImageUrl())
            .questions(questionDetails)
            .partAnswerChoices(partAnswerChoices)
            .build();
    }
    
    /**
     * Check if R&W part uses pool answers (Part 1, 2, 3).
     */
    private boolean isRwPoolAnswerTypePart(String partNumber) {
        if (partNumber == null) {
            return false;
        }
        try {
            int num = Integer.parseInt(partNumber);
            return num >= 1 && num <= 3;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    /**
     * Check if R&W part is MCQ type (Part 4).
     */
    private boolean isRwMcqTypePart(String partNumber) {
        if (partNumber == null) {
            return false;
        }
        try {
            int num = Integer.parseInt(partNumber);
            return num == 4;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    private StartFlyerSectionPracticeResponse.PartSummary buildSpeakingPartSummary(
            FlyerSpeakingPart part) {
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
            part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.S);
        
        List<StartFlyerSectionPracticeResponse.QuestionDetail> questionDetails = 
            questions.stream()
                .map(q -> buildQuestionDetail(q, true))
                .collect(Collectors.toList());
        
        return StartFlyerSectionPracticeResponse.PartSummary.builder()
            .partNumber(part.getPartNumber())
            .partId(part.getId())
            .questionCount(questions.size())
            .audioUrl(part.getAudioUrl())
            .imageUrl(part.getImageUrl())
            .questions(questionDetails)
            .build();
    }

    private StartFlyerSectionPracticeResponse.QuestionDetail buildQuestionDetail(
            FlyerQuestion question, boolean includeAnswerChoices) {
        
        List<StartFlyerSectionPracticeResponse.AnswerChoice> choices = null;
        
        if (includeAnswerChoices) {
            // Get answer choices WITHOUT revealing correct answers
            List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(question.getId());
            choices = answers.stream()
                .map(a -> StartFlyerSectionPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    // Note: isCorrect is NOT included for security
                    .build())
                .collect(Collectors.toList());
        }
        
        return StartFlyerSectionPracticeResponse.QuestionDetail.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(choices)
            .build();
    }
    
    /**
     * Score a Listening part based on its type.
     * - Part 1, 3, 5: Matching type - user selects from part-level answer pool
     * - Part 2: Text fill type - user types text answers
     * - Part 4: MCQ type - user selects from per-question choices
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreListeningPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        String partNumber = partAnswer.getPartNumber();
        
        if (isMatchingTypePart(partNumber)) {
            // Part 1, 3, 5: Matching type
            return scoreMatchingPart(history, partAnswer);
        } else if (isMcqTypePart(partNumber)) {
            // Part 4: MCQ type
            return scoreMcqPart(history, partAnswer, EFlyerSkill.L);
        } else {
            // Part 2: Text fill type
            return scoreTextFillPart(history, partAnswer);
        }
    }
    
    /**
     * Score a Reading & Writing part based on its type.
     * - Part 1, 2, 3: Pool answer type - user selects from part-level answer pool
     * - Part 4: MCQ type - user selects from per-question choices
     * - Part 5, 6, 7: Text fill type - user types text answers
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreReadingWritingPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        String partNumber = partAnswer.getPartNumber();
        
        if (isRwPoolAnswerTypePart(partNumber)) {
            // Part 1, 2, 3: Pool answer type (same as matching)
            return scoreMatchingPart(history, partAnswer);
        } else if (isRwMcqTypePart(partNumber)) {
            // Part 4: MCQ type
            return scoreMcqPart(history, partAnswer, EFlyerSkill.RW);
        } else {
            // Part 5, 6, 7: Text fill type
            return scoreTextFillPart(history, partAnswer);
        }
    }
    
    /**
     * Score matching type parts (Part 1, 3, 5).
     * User selects answerId for each questionId from the part-level answer pool.
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreMatchingPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        Map<String, String> matchingAnswers = partAnswer.getMatchingAnswers();
        if (matchingAnswers == null || matchingAnswers.isEmpty()) {
            throw new IllegalArgumentException("Matching answers are required for Part " + partAnswer.getPartNumber());
        }
        
        int correctCount = 0;
        int totalQuestions = matchingAnswers.size();
        
        for (Map.Entry<String, String> entry : matchingAnswers.entrySet()) {
            Long questionId = Long.parseLong(entry.getKey());
            Long selectedAnswerId = Long.parseLong(entry.getValue());
            
            // Get the correct answer for this question
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(questionId);
            
            if (correctAnswer != null && correctAnswer.getId().equals(selectedAnswerId)) {
                correctCount++;
            }
        }
        
        double score = totalQuestions > 0 ? (correctCount * 10.0) / totalQuestions : 0.0;
        
        // Save answer record
        try {
            String answerJson = objectMapper.writeValueAsString(matchingAnswers);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(answerJson)
                .score(BigDecimal.valueOf(score).setScale(2, RoundingMode.HALF_UP))
                .type(EFlyerSkill.L)
                .build();
            partAnswerRepository.save(answerEntity);
        } catch (JsonProcessingException e) {
            log.error("Error serializing matching answers", e);
        }
        
        return SubmitFlyerSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .correctCount(correctCount)
            .totalQuestions(totalQuestions)
            .score(score)
            .scored(true)
            .build();
    }
    
    /**
     * Score text fill type parts (Part 2).
     * User types text answers for each question.
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreTextFillPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        Map<String, String> textAnswers = partAnswer.getTextAnswers();
        if (textAnswers == null || textAnswers.isEmpty()) {
            throw new IllegalArgumentException("Text answers are required for Part " + partAnswer.getPartNumber());
        }
        
        int correctCount = 0;
        int totalQuestions = textAnswers.size();
        
        for (Map.Entry<String, String> entry : textAnswers.entrySet()) {
            Long questionId = Long.parseLong(entry.getKey());
            String userAnswer = entry.getValue().trim().toLowerCase();
            
            // Get the correct answer for this question
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(questionId);
            
            if (correctAnswer != null && correctAnswer.getContent() != null) {
                String correctText = correctAnswer.getContent().trim().toLowerCase();
                if (correctText.equals(userAnswer)) {
                    correctCount++;
                }
            }
        }
        
        double score = totalQuestions > 0 ? (correctCount * 10.0) / totalQuestions : 0.0;
        
        // Save answer record
        try {
            String answerJson = objectMapper.writeValueAsString(textAnswers);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(answerJson)
                .score(BigDecimal.valueOf(score).setScale(2, RoundingMode.HALF_UP))
                .type(EFlyerSkill.L)
                .build();
            partAnswerRepository.save(answerEntity);
        } catch (JsonProcessingException e) {
            log.error("Error serializing text answers", e);
        }
        
        return SubmitFlyerSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .correctCount(correctCount)
            .totalQuestions(totalQuestions)
            .score(score)
            .scored(true)
            .build();
    }

    private SubmitFlyerSectionPracticeResponse.PartResult scoreMcqPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer,
            EFlyerSkill skill) {
        
        Map<String, String> mcqAnswers = partAnswer.getMcqAnswers();
        if (mcqAnswers == null || mcqAnswers.isEmpty()) {
            throw new IllegalArgumentException("MCQ answers are required");
        }
        
        int correctCount = 0;
        int totalQuestions = mcqAnswers.size();
        
        // Grade each answer
        for (Map.Entry<String, String> entry : mcqAnswers.entrySet()) {
            Long selectedAnswerId = Long.parseLong(entry.getValue());
            
            // Check if selected answer is correct
            FlyerPartAnswer selectedAnswer = flyerAnswerRepository.findById(selectedAnswerId)
                .orElse(null);
            
            if (selectedAnswer != null && Boolean.TRUE.equals(selectedAnswer.getIsCorrect())) {
                correctCount++;
            }
        }
        
        // Calculate score (0-10 scale)
        double score = totalQuestions > 0 ? (correctCount * 10.0) / totalQuestions : 0.0;
        
        // Save answer record
        try {
            String answerJson = objectMapper.writeValueAsString(mcqAnswers);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(answerJson)
                .score(BigDecimal.valueOf(score).setScale(2, RoundingMode.HALF_UP))
                .type(skill)
                .build();
            partAnswerRepository.save(answerEntity);
        } catch (JsonProcessingException e) {
            log.error("Error serializing MCQ answers", e);
        }
        
        return SubmitFlyerSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .correctCount(correctCount)
            .totalQuestions(totalQuestions)
            .score(score)
            .scored(true)
            .build();
    }

    private SubmitFlyerSectionPracticeResponse.PartResult storeSpeakingPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        // Store speaking answer (audio data or text) without grading
        UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
            .sectionHistory(history)
            .partId(partAnswer.getPartId())
            .answer(partAnswer.getAudioBase64() != null ? partAnswer.getAudioBase64() : partAnswer.getFreeTextAnswer())
            .type(EFlyerSkill.S)
            .build();
        partAnswerRepository.save(answerEntity);
        
        return SubmitFlyerSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .totalQuestions(1)
            .scored(false)
            .build();
    }

    private Boolean checkFullTestCompletion(FlyerSectionHistory history) {
        if (history.getFullTestHistory() == null) {
            return null;
        }
        
        FullFlyerTestHistory fullTest = history.getFullTestHistory();
        
        // Count completed sections
        long completedCount = sectionHistoryRepository.countByFullTestHistoryIdAndStatus(
            fullTest.getId(), ETestStatus.COMPLETED);
        
        // Get total sections for this test
        long totalSections = sectionRepository.countByTestId(fullTest.getTest().getId());
        
        if (completedCount >= totalSections) {
            // All sections completed - update full test
            List<FlyerSectionHistory> sectionHistories = 
                sectionHistoryRepository.findByFullTestHistoryId(fullTest.getId());
            
            BigDecimal totalScore = BigDecimal.ZERO;
            int scoredCount = 0;
            
            for (FlyerSectionHistory sh : sectionHistories) {
                if (sh.getScore() != null) {
                    totalScore = totalScore.add(sh.getScore());
                    scoredCount++;
                }
            }
            
            BigDecimal avgScore = scoredCount > 0 
                ? totalScore.divide(BigDecimal.valueOf(scoredCount), 2, RoundingMode.HALF_UP) 
                : null;
            
            fullTest.setStatus(ETestStatus.COMPLETED);
            fullTest.setEndTime(LocalDateTime.now());
            fullTest.setScore(avgScore);
            fullTestHistoryRepository.save(fullTest);
            
            log.info("Auto-completed full Flyer test: id={}, score={}", fullTest.getId(), avgScore);
            return true;
        }
        
        return false;
    }

    private FlyerSectionPracticeHistoryItem mapToHistoryItem(FlyerSectionHistory history) {
        return FlyerSectionPracticeHistoryItem.builder()
            .historyId(history.getId())
            .sectionId(history.getSection().getId())
            .sectionName(history.getSection().getName())
            .skill(history.getSection().getSkill())
            .startTime(history.getStartTime())
            .endTime(history.getEndTime())
            .score(history.getScore() != null ? history.getScore().doubleValue() : null)
            .status(history.getStatus().name())
            .isPartOfFullTest(history.getFullTestHistory() != null)
            .fullTestHistoryId(history.getFullTestHistory() != null 
                ? history.getFullTestHistory().getId() : null)
            .build();
    }
    
    // =====================================
    // Helper methods for skill-specific responses
    // =====================================
    
    /**
     * Create section history (common logic for all skills).
     */
    private FlyerSectionHistory createSectionHistory(
            StartFlyerSectionPracticeRequest request, Long userId) {
        
        // Validate user
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Validate section
        FlyerSection section = sectionRepository.findById(request.getSectionId())
            .orElseThrow(() -> new ResourceNotFoundException("Section not found"));
        
        // Validate full test history if provided
        FullFlyerTestHistory fullTestHistory = null;
        if (request.getFullTestHistoryId() != null) {
            fullTestHistory = fullTestHistoryRepository.findById(request.getFullTestHistoryId())
                .orElseThrow(() -> new ResourceNotFoundException("Full test history not found"));
            
            if (!fullTestHistory.getUser().getId().equals(userId)) {
                throw new IllegalStateException("Full test history does not belong to this user");
            }
            
            if (fullTestHistory.getStatus() != ETestStatus.IN_PROGRESS) {
                throw new IllegalStateException("Full test is not in progress");
            }
            
            if (section.getTest() == null
                || !section.getTest().getId().equals(fullTestHistory.getTest().getId())) {
                throw new IllegalStateException(
                    "Section does not belong to the test of this full test history");
            }
        }
        
        // Create and save history
        FlyerSectionHistory history = FlyerSectionHistory.builder()
            .user(user)
            .section(section)
            .fullTestHistory(fullTestHistory)
            .startTime(LocalDateTime.now())
            .status(ETestStatus.IN_PROGRESS)
            .build();
        
        return sectionHistoryRepository.save(history);
    }
    
    /**
     * Build Listening part response.
     */
    private StartFlyerListeningPracticeResponse.ListeningPart buildListeningPart(
            FlyerListeningPart part) {
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
            part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
        
        String partNumber = part.getPartNumber();
        boolean isMatchingType = isMatchingTypePart(partNumber);
        boolean isMcqType = isMcqTypePart(partNumber);
        
        // Part-level answer choices for matching types (Part 1, 3, 5)
        List<StartFlyerListeningPracticeResponse.AnswerChoice> partAnswerChoices = null;
        if (isMatchingType) {
            List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
            partAnswerChoices = partAnswers.stream()
                .map(a -> StartFlyerListeningPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        }
        
        // Build questions
        List<StartFlyerListeningPracticeResponse.ListeningQuestion> listeningQuestions = 
            questions.stream()
                .map(q -> buildListeningQuestion(q, isMcqType))
                .collect(Collectors.toList());
        
        return StartFlyerListeningPracticeResponse.ListeningPart.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .audioUrl(part.getAudioUrl())
            .content(part.getContent())
            .imageUrl(part.getImageUrl())
            .questions(listeningQuestions)
            .partAnswerChoices(partAnswerChoices)
            .build();
    }
    
    /**
     * Build Listening question.
     */
    private StartFlyerListeningPracticeResponse.ListeningQuestion buildListeningQuestion(
            FlyerQuestion question, boolean includeMcqChoices) {
        
        List<StartFlyerListeningPracticeResponse.AnswerChoice> answerChoices = null;
        if (includeMcqChoices) {
            List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(question.getId());
            answerChoices = answers.stream()
                .map(a -> StartFlyerListeningPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        }
        
        return StartFlyerListeningPracticeResponse.ListeningQuestion.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(answerChoices)
            .build();
    }
    
    /**
     * Build Reading & Writing part response.
     */
    private StartFlyerReadingWritingPracticeResponse.ReadingWritingPart buildReadingWritingPart(
            FlyerReadingWritingPart part) {
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
            part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
        
        String partNumber = part.getPartNumber();
        boolean isPoolAnswerType = isRwPoolAnswerTypePart(partNumber);
        boolean isMcqType = isRwMcqTypePart(partNumber);
        
        // Part-level answer choices for pool answer types (Part 1, 2, 3)
        List<StartFlyerReadingWritingPracticeResponse.AnswerChoice> partAnswerChoices = null;
        if (isPoolAnswerType) {
            List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
            partAnswerChoices = partAnswers.stream()
                .map(a -> StartFlyerReadingWritingPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        }
        
        // Build questions (empty for Part 7)
        List<StartFlyerReadingWritingPracticeResponse.ReadingWritingQuestion> rwQuestions = 
            questions.stream()
                .map(q -> buildReadingWritingQuestion(q, isMcqType))
                .collect(Collectors.toList());
        
        return StartFlyerReadingWritingPracticeResponse.ReadingWritingPart.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .content(part.getContent())
            .imageUrl(part.getImageUrl())
            .questions(rwQuestions)
            .partAnswerChoices(partAnswerChoices)
            .build();
    }
    
    /**
     * Build Reading & Writing question.
     */
    private StartFlyerReadingWritingPracticeResponse.ReadingWritingQuestion buildReadingWritingQuestion(
            FlyerQuestion question, boolean includeMcqChoices) {
        
        List<StartFlyerReadingWritingPracticeResponse.AnswerChoice> answerChoices = null;
        if (includeMcqChoices) {
            List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(question.getId());
            answerChoices = answers.stream()
                .map(a -> StartFlyerReadingWritingPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        }
        
        return StartFlyerReadingWritingPracticeResponse.ReadingWritingQuestion.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(answerChoices)
            .build();
    }
    
    /**
     * Build Speaking part response.
     */
    private StartFlyerSpeakingPracticeResponse.SpeakingPart buildSpeakingPart(
            FlyerSpeakingPart part) {
        
        List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
            part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.S);
        
        // Build questions (empty for Part 4, 5)
        List<StartFlyerSpeakingPracticeResponse.SpeakingQuestion> speakingQuestions = 
            questions.stream()
                .map(this::buildSpeakingQuestion)
                .collect(Collectors.toList());
        
        return StartFlyerSpeakingPracticeResponse.SpeakingPart.builder()
            .partNumber(part.getPartNumber())
            .partId(part.getId())
            .questionCount(questions.size())
            .imageUrl(part.getImageUrl())
            .content(null)  // Speaking part doesn't have content field
            .questions(speakingQuestions)
            .build();
    }
    
    /**
     * Build Speaking question.
     */
    private StartFlyerSpeakingPracticeResponse.SpeakingQuestion buildSpeakingQuestion(
            FlyerQuestion question) {
        
        // Get sample answers
        List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(question.getId());
        List<StartFlyerSpeakingPracticeResponse.SampleAnswer> sampleAnswers = answers.stream()
            .map(a -> StartFlyerSpeakingPracticeResponse.SampleAnswer.builder()
                .answerId(a.getId())
                .content(a.getContent())
                .imageUrl(a.getImageUrl())
                .build())
            .collect(Collectors.toList());
        
        return StartFlyerSpeakingPracticeResponse.SpeakingQuestion.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(sampleAnswers)
            .build();
    }
    
    // =====================================
    // Result detail builders
    // =====================================
    
    /**
     * Build detailed result for Listening part.
     */
    private FlyerSectionPracticeResultResponse.PartResultDetail buildListeningPartResult(
            UserFlyerPartAnswer userAnswer) {
        
        try {
            // Now we have partId directly from entity!
            Long partId = userAnswer.getPartId();
            if (partId == null) {
                log.warn("partId is null for answer id={}", userAnswer.getId());
                return null;
            }
            
            FlyerListeningPart part = listeningPartRepository.findById(partId).orElse(null);
            if (part == null) {
                return null;
            }
            
            // Parse user answer JSON
            ObjectMapper mapper = new ObjectMapper();
            @SuppressWarnings("unchecked")
            Map<String, String> answerMap = mapper.readValue(userAnswer.getAnswer(), Map.class);
            
            // Get all questions for this part
            List<FlyerQuestion> allQuestions = questionRepository.findByPartId(partId);
            
            // Filter to only questions that user answered (present in answer JSON)
            List<Long> answeredQuestionIds = answerMap.keySet().stream()
                .map(Long::parseLong)
                .collect(Collectors.toList());
            List<FlyerQuestion> questions = allQuestions.stream()
                .filter(q -> answeredQuestionIds.contains(q.getId()))
                .collect(Collectors.toList());
            
            // Build question results
            List<FlyerSectionPracticeResultResponse.QuestionResultDetail> questionResults = new ArrayList<>();
            
            for (FlyerQuestion question : questions) {
                String userAnswerValue = answerMap.get(String.valueOf(question.getId()));
                
                // Get correct answer
                FlyerPartAnswer correctAnswer = flyerAnswerRepository
                    .findByQuestionIdAndIsCorrectTrue(question.getId());
                
                // Determine if user answer is correct
                Boolean isCorrect = false;
                Long userSelectedAnswerId = null;
                String userSelectedContent = null;
                
                if (userAnswerValue != null && correctAnswer != null) {
                    try {
                        userSelectedAnswerId = Long.parseLong(userAnswerValue);
                        isCorrect = userSelectedAnswerId.equals(correctAnswer.getId());
                        
                        // Get user selected answer content
                        if (userSelectedAnswerId != null) {
                            FlyerPartAnswer userSelectedAnswer = flyerAnswerRepository
                                .findById(userSelectedAnswerId).orElse(null);
                            if (userSelectedAnswer != null) {
                                userSelectedContent = userSelectedAnswer.getContent();
                            }
                        }
                    } catch (NumberFormatException e) {
                        // For text answers (Part 2), compare text directly
                        isCorrect = userAnswerValue.trim().equalsIgnoreCase(
                            correctAnswer.getContent() != null ? correctAnswer.getContent().trim() : "");
                        userSelectedContent = userAnswerValue;
                    }
                }
                
                questionResults.add(FlyerSectionPracticeResultResponse.QuestionResultDetail.builder()
                    .questionId(question.getId())
                    .questionNumber(question.getQuestionNumber())
                    .questionText(question.getQuestionText())
                    .imageUrl(question.getImageUrl())
                    .userSelectedAnswerId(userSelectedAnswerId)
                    .userSelectedContent(userSelectedContent)
                    .correctAnswerId(correctAnswer != null ? correctAnswer.getId() : null)
                    .correctAnswerContent(correctAnswer != null ? correctAnswer.getContent() : null)
                    .isCorrect(isCorrect)
                    .build());
            }
            
            return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                .partNumber(String.valueOf(part.getPartNumber()))
                .partId(part.getId())
                .content(part.getContent())
                .audioUrl(part.getAudioUrl())
                .imageUrl(part.getImageUrl())
                .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer.getReview())
                .questionResults(questionResults)
                .build();
                
        } catch (Exception e) {
            log.error("Error building listening part result: {}", e.getMessage());
            return null;
        }
    }
    
    /**
     * Build detailed result for Reading & Writing part.
     */
    private FlyerSectionPracticeResultResponse.PartResultDetail buildReadingWritingPartResult(
            UserFlyerPartAnswer userAnswer) {
        
        try {
            // Now we have partId directly from entity!
            Long partId = userAnswer.getPartId();
            if (partId == null) {
                log.warn("partId is null for answer id={}", userAnswer.getId());
                return null;
            }
            
            FlyerReadingWritingPart part = readingWritingPartRepository.findById(partId).orElse(null);
            if (part == null) {
                return null;
            }
            
            // Parse user answer JSON
            ObjectMapper mapper = new ObjectMapper();
            @SuppressWarnings("unchecked")
            Map<String, String> answerMap = mapper.readValue(userAnswer.getAnswer(), Map.class);
            
            // Get all questions for this part
            List<FlyerQuestion> allQuestions = questionRepository.findByPartId(partId);
            
            // Filter to only questions that user answered (present in answer JSON)
            List<Long> answeredQuestionIds = answerMap.keySet().stream()
                .map(Long::parseLong)
                .collect(Collectors.toList());
            List<FlyerQuestion> questions = allQuestions.stream()
                .filter(q -> answeredQuestionIds.contains(q.getId()))
                .collect(Collectors.toList());
            
            // Build question results
            List<FlyerSectionPracticeResultResponse.QuestionResultDetail> questionResults = new ArrayList<>();
            
            for (FlyerQuestion question : questions) {
                String userAnswerValue = answerMap.get(String.valueOf(question.getId()));
                
                // Get correct answer
                FlyerPartAnswer correctAnswer = flyerAnswerRepository
                    .findByQuestionIdAndIsCorrectTrue(question.getId());
                
                // Determine if user answer is correct
                Boolean isCorrect = false;
                Long userSelectedAnswerId = null;
                String userSelectedContent = null;
                
                if (userAnswerValue != null && correctAnswer != null) {
                    try {
                        userSelectedAnswerId = Long.parseLong(userAnswerValue);
                        isCorrect = userSelectedAnswerId.equals(correctAnswer.getId());
                        
                        // Get user selected answer content
                        if (userSelectedAnswerId != null) {
                            FlyerPartAnswer userSelectedAnswer = flyerAnswerRepository
                                .findById(userSelectedAnswerId).orElse(null);
                            if (userSelectedAnswer != null) {
                                userSelectedContent = userSelectedAnswer.getContent();
                            }
                        }
                    } catch (NumberFormatException e) {
                        // For text answers, compare text directly
                        isCorrect = userAnswerValue.trim().equalsIgnoreCase(
                            correctAnswer.getContent() != null ? correctAnswer.getContent().trim() : "");
                        userSelectedContent = userAnswerValue;
                    }
                }
                
                questionResults.add(FlyerSectionPracticeResultResponse.QuestionResultDetail.builder()
                    .questionId(question.getId())
                    .questionNumber(question.getQuestionNumber())
                    .questionText(question.getQuestionText())
                    .imageUrl(question.getImageUrl())
                    .userSelectedAnswerId(userSelectedAnswerId)
                    .userSelectedContent(userSelectedContent)
                    .correctAnswerId(correctAnswer != null ? correctAnswer.getId() : null)
                    .correctAnswerContent(correctAnswer != null ? correctAnswer.getContent() : null)
                    .isCorrect(isCorrect)
                    .build());
            }
            
            return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                .partNumber(String.valueOf(part.getPartNumber()))
                .partId(part.getId())
                .content(part.getContent())
                .audioUrl(null)
                .imageUrl(part.getImageUrl())
                .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer.getReview())
                .questionResults(questionResults)
                .build();
                
        } catch (Exception e) {
            log.error("Error building reading/writing part result: {}", e.getMessage());
            return null;
        }
    }
    
    /**
     * Build detailed result for Speaking part.
     */
    private FlyerSectionPracticeResultResponse.PartResultDetail buildSpeakingPartResult(
            UserFlyerPartAnswer userAnswer) {
        
        try {
            // Now we have partId directly from entity!
            Long partId = userAnswer.getPartId();
            FlyerSpeakingPart part = null;
            
            if (partId != null) {
                part = speakingPartRepository.findById(partId).orElse(null);
            }
            
            return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                .partNumber(part != null ? String.valueOf(part.getPartNumber()) : null)
                .partId(partId)
                .content(null)
                .audioUrl(null)
                .imageUrl(part != null ? part.getImageUrl() : null)
                .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer.getReview())
                .questionResults(null)
                .userAnswer(userAnswer.getAnswer())
                .aiReview(userAnswer.getReview())
                .build();
                
        } catch (Exception e) {
            log.error("Error building speaking part result: {}", e.getMessage());
            return null;
        }
    }
    
    // =====================================
    // Request DTO converters
    // =====================================
    
    /**
     * Convert Listening request to generic request format.
     */
    private SubmitFlyerSectionPracticeRequest convertListeningRequest(
            SubmitFlyerListeningPracticeRequest request) {
        
        List<SubmitFlyerSectionPracticeRequest.PartAnswerRequest> partAnswers = request.getPartAnswers().stream()
            .map(pa -> {
                SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer = 
                    new SubmitFlyerSectionPracticeRequest.PartAnswerRequest();
                partAnswer.setPartNumber(pa.getPartNumber());
                partAnswer.setPartId(pa.getPartId());
                partAnswer.setMcqAnswers(pa.getMcqAnswers());
                partAnswer.setMatchingAnswers(pa.getMatchingAnswers());
                partAnswer.setTextAnswers(pa.getTextAnswers());
                return partAnswer;
            })
            .collect(Collectors.toList());
        
        SubmitFlyerSectionPracticeRequest oldRequest = new SubmitFlyerSectionPracticeRequest();
        oldRequest.setPartAnswers(partAnswers);
        oldRequest.setSubmitTime(request.getSubmitTime());
        return oldRequest;
    }
    
    /**
     * Convert Reading & Writing request to generic request format.
     */
    private SubmitFlyerSectionPracticeRequest convertReadingWritingRequest(
            SubmitFlyerReadingWritingPracticeRequest request) {
        
        List<SubmitFlyerSectionPracticeRequest.PartAnswerRequest> partAnswers = request.getPartAnswers().stream()
            .map(pa -> {
                SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer = 
                    new SubmitFlyerSectionPracticeRequest.PartAnswerRequest();
                partAnswer.setPartNumber(pa.getPartNumber());
                partAnswer.setPartId(pa.getPartId());
                partAnswer.setMcqAnswers(pa.getMcqAnswers());
                partAnswer.setMatchingAnswers(pa.getMatchingAnswers());
                partAnswer.setTextAnswers(pa.getTextAnswers());
                partAnswer.setFreeTextAnswer(pa.getFreeTextAnswer());
                return partAnswer;
            })
            .collect(Collectors.toList());
        
        SubmitFlyerSectionPracticeRequest oldRequest = new SubmitFlyerSectionPracticeRequest();
        oldRequest.setPartAnswers(partAnswers);
        oldRequest.setSubmitTime(request.getSubmitTime());
        return oldRequest;
    }
    
    /**
     * Convert Speaking request to generic request format.
     */
    private SubmitFlyerSectionPracticeRequest convertSpeakingRequest(
            SubmitFlyerSpeakingPracticeRequest request) {
        
        List<SubmitFlyerSectionPracticeRequest.PartAnswerRequest> partAnswers = request.getPartAnswers().stream()
            .map(pa -> {
                SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer = 
                    new SubmitFlyerSectionPracticeRequest.PartAnswerRequest();
                partAnswer.setPartNumber(pa.getPartNumber());
                partAnswer.setPartId(pa.getPartId());
                partAnswer.setFreeTextAnswer(pa.getFreeTextAnswer());
                partAnswer.setAudioBase64(pa.getAudioBase64());
                partAnswer.setAudioMimeType(pa.getAudioMimeType());
                return partAnswer;
            })
            .collect(Collectors.toList());
        
        SubmitFlyerSectionPracticeRequest oldRequest = new SubmitFlyerSectionPracticeRequest();
        oldRequest.setPartAnswers(partAnswers);
        oldRequest.setSubmitTime(request.getSubmitTime());
        return oldRequest;
    }
}
