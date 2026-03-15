package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentRequest;
import com.us.aivstep.dto.ai.FlyerWritingAssessmentResponse;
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
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSpeakingPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSpeakingPracticeResponse;
import com.us.aivstep.dto.ai.flyer_speaking.*;
import com.us.aivstep.entity.*;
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
import com.us.aivstep.service.AudioStorageService;
import com.us.aivstep.service.FlyerSectionPracticeService;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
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
    private final AiServiceClient aiServiceClient;
    private final AiServiceProperties aiServiceProperties;
    private final AudioStorageService audioStorageService;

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
        
        // Increment section attempt count on start
        section.setAttemptCount((section.getAttemptCount() == null ? 0 : section.getAttemptCount()) + 1);
        sectionRepository.save(section);
        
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
        parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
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
        parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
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
        parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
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
        
        // Create map from submitted answers for quick lookup
        Map<Long, SubmitFlyerSectionPracticeRequest.PartAnswerRequest> submissionMap = 
            request.getPartAnswers() != null 
                ? request.getPartAnswers().stream()
                    .collect(Collectors.toMap(
                        SubmitFlyerSectionPracticeRequest.PartAnswerRequest::getPartId,
                        java.util.function.Function.identity(),
                        (existing, replacement) -> replacement))
                : Map.of();
        
        // Get ALL parts from section metadata (source of truth)
        List<SubmitFlyerSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
        int sectionTotalCorrect = 0;
        int sectionTotalQuestions = 0;
        
        if (skill == EFlyerSkill.L) {
            // Process ALL Listening parts
            List<FlyerListeningPart> allParts = listeningPartRepository.findBySectionId(section.getId());
            allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
            for (FlyerListeningPart part : allParts) {
                SubmitFlyerSectionPracticeRequest.PartAnswerRequest submission = 
                    submissionMap.get(part.getId());
                
                SubmitFlyerSectionPracticeResponse.PartResult result;
                if (submission != null) {
                    result = scoreListeningPart(history, submission);
                } else {
                    // No submission for this part - create empty result
                    result = createEmptyPartResult(history, part.getId(), part.getPartNumber(), 
                        com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
                }
                
                partResults.add(result);
                if (result.getCorrectCount() != null) {
                    sectionTotalCorrect += result.getCorrectCount();
                }
                if (result.getTotalQuestions() != null) {
                    sectionTotalQuestions += result.getTotalQuestions();
                }
            }
        } else if (skill == EFlyerSkill.RW) {
            // Process ALL Reading & Writing parts
            List<FlyerReadingWritingPart> allParts = readingWritingPartRepository.findBySectionId(section.getId());
            allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
            for (FlyerReadingWritingPart part : allParts) {
                SubmitFlyerSectionPracticeRequest.PartAnswerRequest submission = 
                    submissionMap.get(part.getId());
                
                SubmitFlyerSectionPracticeResponse.PartResult result;
                if (submission != null) {
                    result = scoreReadingWritingPart(history, submission);
                } else {
                    // No submission for this part - create empty result
                    result = createEmptyPartResult(history, part.getId(), part.getPartNumber(), 
                        com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
                }
                
                partResults.add(result);
                if (result.getCorrectCount() != null) {
                    sectionTotalCorrect += result.getCorrectCount();
                }
                if (result.getTotalQuestions() != null) {
                    sectionTotalQuestions += result.getTotalQuestions();
                }
            }
        } else {
            // Speaking - process only submitted parts (no auto-scoring)
            List<FlyerSpeakingPart> allParts = speakingPartRepository.findBySectionId(section.getId());
            allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
            log.info("Speaking submit - DB parts count={}, partIds={}", allParts.size(), 
                allParts.stream().map(p -> p.getId() + "(#" + p.getPartNumber() + ")").collect(Collectors.toList()));
            log.info("Speaking submit - Submitted partIds={}", submissionMap.keySet());
            
            double totalSpeakingScore = 0;
            int scoredParts = 0;
            
            // Variables to hold part results for final report
            Part1Response p1 = null;
            Part2Response p2 = null;
            Part3Response p3 = null;
            Part4Response p4 = null;
            
            for (FlyerSpeakingPart part : allParts) {
                SubmitFlyerSectionPracticeRequest.PartAnswerRequest submission = 
                    submissionMap.get(part.getId());
                
                log.info("Speaking submit - Processing part id={}, partNumber={}, hasSubmission={}, hasAudio={}",
                    part.getId(), part.getPartNumber(), submission != null,
                    submission != null && submission.getAudioBase64() != null && !submission.getAudioBase64().isEmpty());
                
                if (submission != null) {
                    SubmitFlyerSectionPracticeResponse.PartResult result = 
                        scoreSpeakingPartWithAI(history, submission);
                    partResults.add(result);
                    
                    if (result.getScore() != null) {
                        totalSpeakingScore += result.getScore();
                        scoredParts++;
                    }
                    
                    // Parse review for final report
                    if (result.getReview() != null) {
                        try {
                            int partNum = Integer.parseInt(part.getPartNumber());
                            // Greeting (Part 1) is skipped for AI report
                            if (partNum > 1) {
                                int aiPartNum = partNum - 1;
                                switch (aiPartNum) {
                                    case 1 -> p1 = objectMapper.readValue(result.getReview(), Part1Response.class);
                                    case 2 -> p2 = objectMapper.readValue(result.getReview(), Part2Response.class);
                                    case 3 -> p3 = objectMapper.readValue(result.getReview(), Part3Response.class);
                                    case 4 -> p4 = objectMapper.readValue(result.getReview(), Part4Response.class);
                                }
                            }
                        } catch (Exception e) {
                            log.warn("Failed to parse part review for report generation", e);
                        }
                    }
                }
            }
            
            // For Speaking, section total score is average of part scores (1-5 shields)
            if (scoredParts > 0) {
                sectionTotalCorrect = (int) Math.round(totalSpeakingScore / scoredParts);
            }
            
            // Generate Detailed Report if all parts are present
            if (p1 != null && p2 != null && p3 != null && p4 != null) {
                try {
                    String studentName = history.getUser().getFullname() != null 
                        ? history.getUser().getFullname() 
                        : "Student";
                        
                    GenerateReportRequest reportRequest = GenerateReportRequest.builder()
                        .studentName(studentName)
                        .part1Result(p1)
                        .part2Result(p2)
                        .part3Result(p3)
                        .part4Result(p4)
                        .temperature(aiServiceProperties.getDefaultTemperature())
                        .build();
                        
                    FinalReportResponse report = aiServiceClient.callWithFallback(
                        "flyers-speaking", provider -> {
                            reportRequest.setProvider(provider);
                            return aiServiceClient.generateFlyerSpeakingReport(reportRequest);
                        });
                    
                    // Map report to response
                    // Detailed feedback can be returned in 'review' field of response?
                    // SubmitFlyerSectionPracticeResponse has 'review' field? No, history has it.
                    // But response has 'review' string? No, 'reviewAvailable' boolean.
                    // Ah, 'review' in response is serialized object? No.
                    // Wait, SubmitFlyerSectionPracticeResponse doesn't have a 'review' field for the whole section review text?
                    // It has speakingErrors, strengths, improvements, bandLevel.
                    
                    // Update history with detailed feedback and score
                    if (report.getDetailedFeedback() != null) {
                        history.setReview(report.getDetailedFeedback());
                    }
                    // For Flyers Speaking, score is the average shields
                    history.setScore(BigDecimal.valueOf(sectionTotalCorrect));
                    history.setStatus(ETestStatus.COMPLETED);
                    history.setEndTime(request.getSubmitTime());
                    sectionHistoryRepository.save(history);
                    
                    // Check if full test is completed
                    Boolean fullTestCompleted = checkFullTestCompletion(history);

                    // Populate fields
                    return SubmitFlyerSectionPracticeResponse.builder()
                        .historyId(history.getId())
                        .status(history.getStatus().name())
                        .submitTime(request.getSubmitTime())
                        .overallScore((double) sectionTotalCorrect)
                        .partResults(partResults)
                        .reviewAvailable(true)
                        .fullTestCompleted(fullTestCompleted)
                        .sectionShields(sectionTotalCorrect)
                        .bandLevel(report.getShields() + " Shields")
                        .strengths(report.getStrengths() != null ? report.getStrengths().stream().filter(java.util.Objects::nonNull).collect(Collectors.toList()) : null)
                        .improvements(report.getAreasToImprove() != null ? report.getAreasToImprove().stream().filter(java.util.Objects::nonNull).collect(Collectors.toList()) : null)
                        .speakingOverallScores(report.getPartScores() != null ? report.getPartScores().stream()
                            .collect(Collectors.toMap(
                                ps -> ps.getPart(),
                                ps -> SubmitFlyerSectionPracticeResponse.SpeakingOverallScore.builder()
                                    .score(ps.getScore())
                                    .comment(ps.getKeyFeedback())
                                    .build(),
                                (a, b) -> a // Merge function in case of duplicates
                            )) : null)
                        .speakingPartObservations(report.getPartScores() != null ? report.getPartScores().stream()
                            .map(ps -> SubmitFlyerSectionPracticeResponse.SpeakingPartObservation.builder()
                                .part(ps.getPart())
                                .keyObservations(ps.getKeyFeedback() != null ? List.of(ps.getKeyFeedback()) : List.of())
                                .build())
                            .collect(Collectors.toList()) : null)
                        .build();

                } catch (Exception e) {
                    log.error("Failed to generate final report", e);
                }
            }
        }
        
        // Calculate section-level shields (1-5 scale)
        // For Speaking, we already calculated the average shield value in sectionTotalCorrect
        int sectionShields;
        if (skill == EFlyerSkill.S) {
            sectionShields = sectionTotalCorrect;
            // Ensure bounds 1-5
            sectionShields = Math.max(1, Math.min(5, sectionShields));
        } else {
            sectionShields = calculateShields(sectionTotalCorrect, skill);
        }
        
        // Update history - save shields as score (for Flyers, score = shields)
        history.setEndTime(request.getSubmitTime());
        history.setStatus(ETestStatus.COMPLETED);
        history.setScore(BigDecimal.valueOf(sectionShields));
        sectionHistoryRepository.save(history);
        
        // Check if full test is completed
        Boolean fullTestCompleted = checkFullTestCompletion(history);
        
        return SubmitFlyerSectionPracticeResponse.builder()
            .historyId(history.getId())
            .status(history.getStatus().name())
            .submitTime(request.getSubmitTime())
            .overallScore((double) sectionShields)
            .partResults(partResults)
            .reviewAvailable(true)
            .fullTestCompleted(fullTestCompleted)
            .sectionShields(sectionShields)
            .sectionTotalCorrect(sectionTotalCorrect)
            .sectionTotalQuestions(sectionTotalQuestions)
            .build();
    }
    
    /**
     * Create empty part result for parts with no submission.
     * Counts all questions as skipped (0 correct).
     */
    private SubmitFlyerSectionPracticeResponse.PartResult createEmptyPartResult(
            FlyerSectionHistory history,
            Long partId,
            String partNumber,
            com.us.aivstep.enums.flyer.EFlyerQuestionType questionType) {
        
        // Get total questions from metadata
        List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(partId, questionType);
        int totalQuestions = allQuestions.size();
        
        // Save empty answer record
        try {
            String answerJson = objectMapper.writeValueAsString(Map.of());
            EFlyerSkill skill = questionType == com.us.aivstep.enums.flyer.EFlyerQuestionType.L 
                ? EFlyerSkill.L : EFlyerSkill.RW;
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partId)
                .answer(answerJson)
                .score(BigDecimal.ONE) // Minimum shield = 1
                .type(skill)
                .build();
            partAnswerRepository.save(answerEntity);
        } catch (JsonProcessingException e) {
            log.error("Error serializing empty answers", e);
        }
        
        return SubmitFlyerSectionPracticeResponse.PartResult.builder()
            .partNumber(partNumber)
            .partId(partId)
            .correctCount(0)
            .totalQuestions(totalQuestions)
            .score(1.0) // Minimum shields for 0 correct
            .scored(true)
            .shields(1) // Minimum shields for 0 correct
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
            .sectionShields(oldResponse.getSectionShields())
            .sectionTotalCorrect(oldResponse.getSectionTotalCorrect())
            .sectionTotalQuestions(oldResponse.getSectionTotalQuestions())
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
            .sectionShields(oldResponse.getSectionShields())
            .sectionTotalCorrect(oldResponse.getSectionTotalCorrect())
            .sectionTotalQuestions(oldResponse.getSectionTotalQuestions())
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
        
        // Get user answers and create a map by partId for lookup
        List<UserFlyerPartAnswer> userAnswers = partAnswerRepository.findBySectionHistoryId(historyId);
        Map<Long, UserFlyerPartAnswer> userAnswersByPartId = userAnswers.stream()
            .filter(ua -> ua.getPartId() != null)
            .collect(Collectors.toMap(UserFlyerPartAnswer::getPartId, ua -> ua, (a, b) -> a));
        
        // Build detailed results for ALL parts (including unanswered ones)
        List<FlyerSectionPracticeResultResponse.PartResultDetail> partResults = new ArrayList<>();
        
        switch (skill) {
            case L -> {
                List<FlyerListeningPart> allParts = listeningPartRepository.findBySectionId(section.getId());
                allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (FlyerListeningPart part : allParts) {
                    UserFlyerPartAnswer userAnswer = userAnswersByPartId.get(part.getId());
                    FlyerSectionPracticeResultResponse.PartResultDetail detail = 
                        buildListeningPartResultWithPart(part, userAnswer);
                    if (detail != null) {
                        partResults.add(detail);
                    }
                }
            }
            case RW -> {
                List<FlyerReadingWritingPart> allParts = readingWritingPartRepository.findBySectionId(section.getId());
                allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (FlyerReadingWritingPart part : allParts) {
                    UserFlyerPartAnswer userAnswer = userAnswersByPartId.get(part.getId());
                    FlyerSectionPracticeResultResponse.PartResultDetail detail = 
                        buildReadingWritingPartResultWithPart(part, userAnswer);
                    if (detail != null) {
                        partResults.add(detail);
                    }
                }
            }
            case S -> {
                List<FlyerSpeakingPart> allParts = speakingPartRepository.findBySectionId(section.getId());
                allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (FlyerSpeakingPart part : allParts) {
                    UserFlyerPartAnswer userAnswer = userAnswersByPartId.get(part.getId());
                    FlyerSectionPracticeResultResponse.PartResultDetail detail = 
                        buildSpeakingPartResultWithPart(part, userAnswer);
                    if (detail != null) {
                        partResults.add(detail);
                    }
                }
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
                parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (FlyerListeningPart part : parts) {
                    if (shouldIncludePart(part.getPartNumber(), partNumbers)) {
                        summaries.add(buildListeningPartSummary(part));
                    }
                }
            }
            case RW -> {
                List<FlyerReadingWritingPart> parts = 
                    readingWritingPartRepository.findBySectionId(section.getId());
                parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (FlyerReadingWritingPart part : parts) {
                    if (shouldIncludePart(part.getPartNumber(), partNumbers)) {
                        summaries.add(buildReadingWritingPartSummary(part));
                    }
                }
            }
            case S -> {
                List<FlyerSpeakingPart> parts = speakingPartRepository.findBySectionId(section.getId());
                parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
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
        
        // Part 4 (MCQ) needs answer choices at question level
        // Part 3 has a special case: last question is MCQ (choose best name for story)
        // For Part 3, check each question - if it has multiple answers, it's MCQ
        List<StartFlyerSectionPracticeResponse.QuestionDetail> questionDetails = 
            questions.stream()
                .map(q -> buildRwQuestionDetail(q, isMcqType, isPoolAnswerType))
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

        // For example questions (questionNumber == 0), include the correct answer ID and content
        Long correctAnswerId = null;
        String correctAnswerContent = null;
        if (Integer.valueOf(0).equals(question.getQuestionNumber())) {
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(question.getId());
            if (correctAnswer != null) {
                correctAnswerId = correctAnswer.getId();
                correctAnswerContent = correctAnswer.getContent();
            }
        }
        
        return StartFlyerSectionPracticeResponse.QuestionDetail.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(choices)
            .correctAnswerId(correctAnswerId)
            .correctAnswerContent(correctAnswerContent)
            .build();
    }
    
    /**
     * Build question detail for R&W parts with special handling for Part 3.
     * Part 3's last question (choose best name for story) is MCQ type with multiple answers.
     * Other Part 3 questions are fill-in-blank using part-level answer pool.
     */
    private StartFlyerSectionPracticeResponse.QuestionDetail buildRwQuestionDetail(
            FlyerQuestion question, boolean isMcqType, boolean isPoolAnswerType) {
        
        List<StartFlyerSectionPracticeResponse.AnswerChoice> choices = null;
        
        if (isMcqType) {
            // Part 4: all questions are MCQ
            List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(question.getId());
            choices = answers.stream()
                .map(a -> StartFlyerSectionPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        } else if (isPoolAnswerType) {
            // Part 1, 2, 3: check if this specific question has multiple answers (MCQ)
            // Part 3's last question is MCQ (choose best name for story)
            List<FlyerPartAnswer> questionAnswers = flyerAnswerRepository.findByQuestionId(question.getId());
            if (questionAnswers.size() > 1) {
                // This is an MCQ question within a pool-answer part (e.g., Part 3 last question)
                choices = questionAnswers.stream()
                    .map(a -> StartFlyerSectionPracticeResponse.AnswerChoice.builder()
                        .answerId(a.getId())
                        .content(a.getContent())
                        .imageUrl(a.getImageUrl())
                        .build())
                    .collect(Collectors.toList());
            }
            // If only 1 answer or no answer, it's a fill-in-blank question - no answerChoices needed
        }

        // For example questions (questionNumber == 0), include the correct answer ID and content
        Long correctAnswerId = null;
        String correctAnswerContent = null;
        if (Integer.valueOf(0).equals(question.getQuestionNumber())) {
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(question.getId());
            if (correctAnswer != null) {
                correctAnswerId = correctAnswer.getId();
                correctAnswerContent = correctAnswer.getContent();
            }
        }
        
        return StartFlyerSectionPracticeResponse.QuestionDetail.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(choices)
            .correctAnswerId(correctAnswerId)
            .correctAnswerContent(correctAnswerContent)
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
            return scoreMatchingPart(history, partAnswer, EFlyerSkill.L);
        } else if (isMcqTypePart(partNumber)) {
            // Part 4: MCQ type
            return scoreMcqPart(history, partAnswer, EFlyerSkill.L);
        } else {
            // Part 2: Text fill type
            return scoreTextFillPart(history, partAnswer, EFlyerSkill.L);
        }
    }
    
    /**
     * Score a Reading & Writing part based on its type.
     * - Part 1, 2, 3: Pool answer type - user selects from part-level answer pool
     * - Part 4: MCQ type - user selects from per-question choices
     * - Part 5, 6: Text fill type - user types text answers
     * - Part 7: Creative Writing - AI graded
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreReadingWritingPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        String partNumber = partAnswer.getPartNumber();
        
        if (isRwPoolAnswerTypePart(partNumber)) {
            // Part 1, 2, 3: Pool answer type (same as matching)
            return scoreMatchingPart(history, partAnswer, EFlyerSkill.RW);
        } else if (isRwMcqTypePart(partNumber)) {
            // Part 4: MCQ type
            return scoreMcqPart(history, partAnswer, EFlyerSkill.RW);
        } else if (isRwWritingPart(partNumber)) {
            // Part 7: Creative Writing - AI graded
            return scoreWritingPartWithAI(history, partAnswer);
        } else {
            // Part 5, 6: Text fill type
            return scoreTextFillPart(history, partAnswer, EFlyerSkill.RW);
        }
    }
    
    /**
     * Check if R&W part is the writing part (Part 7).
     */
    private boolean isRwWritingPart(String partNumber) {
        if (partNumber == null) {
            return false;
        }
        try {
            int num = Integer.parseInt(partNumber);
            return num == 7;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    /**
     * Score matching type parts (Part 1, 3, 5 for Listening; Part 1, 2, 3 for R&W).
     * User selects answerId for each questionId from the part-level answer pool.
     * Supports both numeric answer IDs and text content matching.
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreMatchingPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer,
            EFlyerSkill skill) {
        
        Map<String, String> matchingAnswers = partAnswer.getMatchingAnswers();
        if (matchingAnswers == null) {
            matchingAnswers = Map.of();  // Treat null as empty (all skipped)
        }
        
        // Get question type based on skill
        com.us.aivstep.enums.flyer.EFlyerQuestionType questionType = 
            skill == EFlyerSkill.L 
                ? com.us.aivstep.enums.flyer.EFlyerQuestionType.L 
                : com.us.aivstep.enums.flyer.EFlyerQuestionType.RW;
        
        // Get all questions from exam metadata (source of truth for totalQuestions)
        List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(
            partAnswer.getPartId(), questionType);
        int totalQuestions = allQuestions.size();
        
        int correctCount = 0;
        
        // Loop through all questions in metadata (not user submission)
        for (FlyerQuestion question : allQuestions) {
            String userAnswerValue = matchingAnswers.get(String.valueOf(question.getId()));
            
            // Skip if user didn't answer this question (counts as 0)
            if (userAnswerValue == null || userAnswerValue.trim().isEmpty()) {
                continue;
            }
            
            // Get the correct answer for this question
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(question.getId());
            
            if (correctAnswer != null) {
                boolean isCorrect = false;
                
                try {
                    // Try to parse as answer ID (numeric)
                    Long selectedAnswerId = Long.parseLong(userAnswerValue);
                    isCorrect = correctAnswer.getId().equals(selectedAnswerId);
                } catch (NumberFormatException e) {
                    // If not numeric, treat as text content and match by content
                    if (correctAnswer.getContent() != null) {
                        String correctText = normalizeTextAnswer(correctAnswer.getContent());
                        String userText = normalizeTextAnswer(userAnswerValue);
                        isCorrect = correctText.equals(userText);
                    }
                }
                
                if (isCorrect) {
                    correctCount++;
                }
            }
        }
        
        // Calculate shields (1-5 scale) based on skill type
        int shields = calculateShields(correctCount, skill);
        
        // Save answer record (score = shields value)
        try {
            String answerJson = objectMapper.writeValueAsString(matchingAnswers);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(answerJson)
                .score(BigDecimal.valueOf(shields))
                .type(skill)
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
            .score((double) shields)
            .scored(true)
            .shields(shields)
            .build();
    }
    
    /**
     * Score text fill type parts (Part 2).
     * User types text answers for each question.
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreTextFillPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer,
            EFlyerSkill skill) {
        
        Map<String, String> textAnswers = partAnswer.getTextAnswers();
        if (textAnswers == null) {
            textAnswers = Map.of();  // Treat null as empty (all skipped)
        }
        
        // Get question type based on skill
        com.us.aivstep.enums.flyer.EFlyerQuestionType questionType = 
            skill == EFlyerSkill.L 
                ? com.us.aivstep.enums.flyer.EFlyerQuestionType.L 
                : com.us.aivstep.enums.flyer.EFlyerQuestionType.RW;
        
        // Get all questions from exam metadata (source of truth for totalQuestions)
        List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(
            partAnswer.getPartId(), questionType);
        int totalQuestions = allQuestions.size();
        
        int correctCount = 0;
        
        // Loop through all questions in metadata (not user submission)
        for (FlyerQuestion question : allQuestions) {
            String userAnswer = textAnswers.get(String.valueOf(question.getId()));
            
            // Skip if user didn't answer this question (counts as 0)
            if (userAnswer == null || userAnswer.trim().isEmpty()) {
                continue;
            }
            
            userAnswer = normalizeTextAnswer(userAnswer);
            
            // Get the correct answer for this question
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(question.getId());
            
            if (correctAnswer != null && correctAnswer.getContent() != null) {
                String correctText = normalizeTextAnswer(correctAnswer.getContent());
                if (compareTextAnswers(userAnswer, correctText)) {
                    correctCount++;
                }
            }
        }
        
        // Calculate shields (1-5 scale) based on skill type
        int shields = calculateShields(correctCount, skill);
        
        // Save answer record (score = shields value)
        try {
            String answerJson = objectMapper.writeValueAsString(textAnswers);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(answerJson)
                .score(BigDecimal.valueOf(shields))
                .type(skill)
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
            .score((double) shields)
            .scored(true)
            .shields(shields)
            .build();
    }
    
    /**
     * Normalize text answer for comparison.
     * - Trims whitespace
     * - Converts to lowercase
     * - Removes extra spaces
     * - Removes common punctuation that shouldn't affect meaning
     */
    private String normalizeTextAnswer(String text) {
        if (text == null) {
            return "";
        }
        return text
            .trim()
            .toLowerCase()
            // Remove multiple spaces
            .replaceAll("\\s+", " ")
            // Remove leading/trailing punctuation (but keep apostrophes for contractions)
            .replaceAll("^[.,!?;:]+|[.,!?;:]+$", "")
            .trim();
    }
    
    /**
     * Compare two text answers for equivalence.
     * Supports exact match and some flexible matching for common variations.
     */
    private boolean compareTextAnswers(String userAnswer, String correctAnswer) {
        if (userAnswer == null || correctAnswer == null) {
            return false;
        }
        
        // Direct equality check (already normalized)
        if (userAnswer.equals(correctAnswer)) {
            return true;
        }
        
        // Check if the answer contains multiple acceptable answers separated by /
        // e.g., "colour/color" means both are acceptable
        if (correctAnswer.contains("/")) {
            String[] alternatives = correctAnswer.split("/");
            for (String alt : alternatives) {
                if (normalizeTextAnswer(alt).equals(userAnswer)) {
                    return true;
                }
            }
        }
        
        return false;
    }

    private SubmitFlyerSectionPracticeResponse.PartResult scoreMcqPart(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer,
            EFlyerSkill skill) {
        
        Map<String, String> mcqAnswers = partAnswer.getMcqAnswers();
        if (mcqAnswers == null) {
            mcqAnswers = Map.of();  // Treat null as empty (all skipped)
        }
        
        // Get question type based on skill
        com.us.aivstep.enums.flyer.EFlyerQuestionType questionType = 
            skill == EFlyerSkill.L 
                ? com.us.aivstep.enums.flyer.EFlyerQuestionType.L 
                : com.us.aivstep.enums.flyer.EFlyerQuestionType.RW;
        
        // Get all questions from exam metadata (source of truth for totalQuestions)
        List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(
            partAnswer.getPartId(), questionType);
        int totalQuestions = allQuestions.size();
        
        int correctCount = 0;
        
        // Loop through all questions in metadata (not user submission)
        for (FlyerQuestion question : allQuestions) {
            String userAnswerValue = mcqAnswers.get(String.valueOf(question.getId()));
            
            // Skip if user didn't answer this question (counts as 0)
            if (userAnswerValue == null || userAnswerValue.trim().isEmpty()) {
                continue;
            }
            
            try {
                Long selectedAnswerId = Long.parseLong(userAnswerValue);
                
                // Check if selected answer is correct
                FlyerPartAnswer selectedAnswer = flyerAnswerRepository.findById(selectedAnswerId)
                    .orElse(null);
                
                if (selectedAnswer != null && Boolean.TRUE.equals(selectedAnswer.getIsCorrect())) {
                    correctCount++;
                }
            } catch (NumberFormatException e) {
                log.warn("Invalid MCQ answer format for question {}: {}. Expected numeric answer ID.", 
                    question.getId(), userAnswerValue);
                // Skip this answer
            }
        }
        
        // Calculate shields (1-5 scale) based on skill type
        int shields = calculateShields(correctCount, skill);
        
        // Save answer record (score = shields value)
        try {
            String answerJson = objectMapper.writeValueAsString(mcqAnswers);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(answerJson)
                .score(BigDecimal.valueOf(shields))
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
            .score((double) shields)
            .scored(true)
            .shields(shields)
            .build();
    }
    
    /**
     * Score R&W Part 7 (Creative Writing) using AI service.
     * This part requires AI assessment as it's free-form writing.
     */
    private SubmitFlyerSectionPracticeResponse.PartResult scoreWritingPartWithAI(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        String studentResponse = partAnswer.getFreeTextAnswer();
        if (studentResponse == null || studentResponse.trim().isEmpty()) {
            // Store empty answer without AI grading (minimum shield = 1)
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer("")
                .score(BigDecimal.ONE) // Minimum shield = 1
                .type(EFlyerSkill.RW)
                .build();
            partAnswerRepository.save(answerEntity);
            
            return SubmitFlyerSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .score(1.0) // Minimum shield = 1
                .scored(true)
                .build();
        }
        
        try {
            // Get the part to retrieve image prompts
            FlyerReadingWritingPart rwPart = readingWritingPartRepository.findById(partAnswer.getPartId())
                .orElseThrow(() -> new ResourceNotFoundException(
                    "Reading & Writing part not found: " + partAnswer.getPartId()));
            
            // Parse image URLs from the part (stored as JSON array string)
            List<String> imagePrompts = new ArrayList<>();
            if (rwPart.getImageUrl() != null && !rwPart.getImageUrl().isEmpty()) {
                try {
                    // Try parsing as JSON array
                    imagePrompts = Arrays.asList(objectMapper.readValue(rwPart.getImageUrl(), String[].class));
                } catch (JsonProcessingException e) {
                    // If not JSON array, treat as single URL
                    imagePrompts = List.of(rwPart.getImageUrl());
                }
            }
            
            // Convert relative paths to full URLs
            imagePrompts = imagePrompts.stream()
                .map(this::resolveImageUrl)
                .collect(Collectors.toList());
            
            // Build AI request
            FlyerWritingAssessmentRequest aiRequest = FlyerWritingAssessmentRequest.builder()
                .temperature(aiServiceProperties.getDefaultTemperature())
                .studentResponse(studentResponse)
                .imagePrompts(imagePrompts)
                .targetLevel("A2")
                .minWordCount(20)
                .build();
            
            log.info("Calling AI service for Flyer writing assessment: partId={}, wordCount={}", 
                partAnswer.getPartId(), studentResponse.split("\\s+").length);
            
            // Call AI service with fallback
            FlyerWritingAssessmentResponse aiResponse = aiServiceClient.callWithFallback(
                "flyers-writing", provider -> {
                    aiRequest.setProvider(provider);
                    return aiServiceClient.assessFlyerWriting(aiRequest);
                });
            
            // Convert AI response to JSON for review field
            String reviewJson = objectMapper.writeValueAsString(aiResponse);
            
            // AI returns score on 0-5 Flyer shield scale, use directly
            Double finalScore = aiResponse.getFinalScore() != null 
                ? aiResponse.getFinalScore()
                : 0.0;
            
            // Save answer with AI shield score and review
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(studentResponse)
                .score(BigDecimal.valueOf(finalScore).setScale(2, RoundingMode.HALF_UP))
                .review(reviewJson)
                .type(EFlyerSkill.RW)
                .build();
            partAnswerRepository.save(answerEntity);
            
            log.info("Flyer writing AI assessment completed: partId={}, shields={}, bandLevel={}", 
                partAnswer.getPartId(), finalScore, aiResponse.getBandLevel());
            
            return SubmitFlyerSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .score(finalScore)
                .scored(true)
                .build();
            
        } catch (AiServiceClient.AiServiceException e) {
            log.error("AI service error while grading Flyer writing Part 7: {}", e.getMessage(), e);
            
            // Store answer without AI grading (fallback)
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(studentResponse)
                .type(EFlyerSkill.RW)
                .review("{\"error\": \"AI grading temporarily unavailable\"}")
                .build();
            partAnswerRepository.save(answerEntity);
            
            return SubmitFlyerSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .scored(false) // Mark as not scored due to AI error
                .build();
            
        } catch (JsonProcessingException e) {
            log.error("Error processing Flyer writing assessment JSON: {}", e.getMessage(), e);
            throw new IllegalStateException("Error processing AI response", e);
        }
    }

    private SubmitFlyerSectionPracticeResponse.PartResult scoreSpeakingPartWithAI(
            FlyerSectionHistory history,
            SubmitFlyerSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        Long userId = history.getUser().getId();
        String audioAccessUrl = null;
        byte[] audioBytes = null;
        String audioMimeType = resolveAudioMimeType(partAnswer.getAudioMimeType(), partAnswer.getAudioBase64());
        String dataUriMimeType = extractDataUriMimeType(partAnswer.getAudioBase64());
        
        // 1. Decode base64 audio to bytes + store file
        if (partAnswer.getAudioBase64() != null && !partAnswer.getAudioBase64().trim().isEmpty()) {
            try {
                // Strip data URI prefix if present
                String rawBase64 = partAnswer.getAudioBase64();
                if (rawBase64.contains(",")) {
                    rawBase64 = rawBase64.split(",")[1];
                }
                audioBytes = java.util.Base64.getDecoder().decode(rawBase64);

                log.info(
                    "Flyer speaking audio payload: partNumber={}, partId={}, requestMimeType={}, dataUriMimeType={}, normalizedMimeType={}, detectedMimeTypeFromBytes={}, decodedSize={} bytes",
                    partAnswer.getPartNumber(),
                    partAnswer.getPartId(),
                    partAnswer.getAudioMimeType(),
                    dataUriMimeType,
                    audioMimeType,
                    detectAudioMimeTypeFromBase64(partAnswer.getAudioBase64()),
                    audioBytes.length
                );

                String filePath = audioStorageService.storeAudioFile(
                    userId,
                    history.getId(),
                    partAnswer.getPartId(),
                    partAnswer.getAudioBase64(),
                    audioMimeType
                );
                
                audioAccessUrl = "uploads/" + filePath;
                log.info("Stored Flyer speaking audio file: path={}", audioAccessUrl);
            } catch (IOException e) {
                log.error("Failed to store Flyer speaking audio file for part {}", partAnswer.getPartId(), e);
                throw new RuntimeException("Failed to store audio file", e);
            }
        }
        
        // 2. Fetch part metadata
        Long partId = partAnswer.getPartId();
        FlyerSpeakingPart part = speakingPartRepository.findById(partId)
            .orElseThrow(() -> new ResourceNotFoundException("Speaking part not found: " + partId));
        
        int dbPartNum = Integer.parseInt(part.getPartNumber());
        
        // Part 1 (Greeting) — just save audio, no AI scoring
        if (dbPartNum == 1) {
            String greetingResultJson = "{\"message\": \"Greeting part recorded successfully\", \"scored\": false}";
            
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(part.getId())
                .answer(audioAccessUrl)
                .score(BigDecimal.ZERO)
                .type(EFlyerSkill.S)
                .review(greetingResultJson)
                .build();
            partAnswerRepository.save(answerEntity);
            
            return SubmitFlyerSectionPracticeResponse.PartResult.builder()
                .partNumber(part.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .scored(false)
                .score(0.0)
                .review(greetingResultJson)
                .build();
        }
        
        // No audio submitted for scored parts — fallback with score=1
        if (audioBytes == null) {
            log.warn("No audio submitted for speaking part {}, saving with default score=1", partId);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer("")
                .score(BigDecimal.ONE)
                .type(EFlyerSkill.S)
                .build();
            partAnswerRepository.save(answerEntity);
            
            return SubmitFlyerSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .scored(true)
                .score(1.0)
                .build();
        }

        // 3. Call AI Service based on AI part number (multipart/form-data)
        // DB Part 2 -> AI Part 1 (Find Differences)
        // DB Part 3 -> AI Part 2 (Information Exchange)
        // DB Part 4 -> AI Part 3 (Picture Story)
        // DB Part 5 -> AI Part 4 (Personal Questions)
        int aiPartNum = dbPartNum - 1;
        String audioFilename = "audio." + getExtensionFromMimeType(audioMimeType);
        log.info(
            "Flyer speaking audio normalized for AI: partId={}, aiPartNum={}, requestMimeType={}, generatedFilename={}",
            partId,
            aiPartNum,
            audioMimeType,
            audioFilename
        );
        final byte[] finalAudioBytes = audioBytes;
        
        try {
            Double aiScore = 1.0;
            String aiReviewJson = null;

            switch (aiPartNum) {
                case 1 -> { // AI Part 1: Find Differences
                    // Fetch images as byte[] for multipart upload
                    byte[] pictureABytes = null;
                    byte[] pictureBBytes = null;
                    
                    if (part.getImageUrl() != null && !part.getImageUrl().isBlank()) {
                        try {
                            List<String> imageUrls = objectMapper.readValue(
                                part.getImageUrl(), 
                                objectMapper.getTypeFactory().constructCollectionType(List.class, String.class)
                            );
                            if (imageUrls.size() >= 1) {
                                pictureABytes = fetchImageAsBytes(imageUrls.get(0));
                            }
                            if (imageUrls.size() >= 2) {
                                pictureBBytes = fetchImageAsBytes(imageUrls.get(1));
                            }
                        } catch (Exception e) {
                            log.warn("Could not parse imageUrl as JSON array for Part 1, treating as single URL: {}", part.getImageUrl());
                            pictureABytes = fetchImageAsBytes(part.getImageUrl());
                            pictureBBytes = pictureABytes;
                        }
                    }
                    
                    // Get expected differences from part-level answers
                    List<FlyerPartAnswer> differences = flyerAnswerRepository.findByPartIdAndType(
                        partId, com.us.aivstep.enums.flyer.EFlyerQuestionType.S);
                    List<String> expectedDifferences = differences.stream()
                        .map(FlyerPartAnswer::getContent)
                        .collect(Collectors.toList());
                    
                    final byte[] finalPictureA = pictureABytes;
                    final byte[] finalPictureB = pictureBBytes;
                    Part1Response response = aiServiceClient.callWithFallback(
                        "flyers-speaking", provider -> aiServiceClient.assessFlyerSpeakingPart1(
                            finalAudioBytes, audioFilename, expectedDifferences, finalPictureA, finalPictureB, provider));
                    aiScore = response.getScore();
                    aiReviewJson = objectMapper.writeValueAsString(response);
                }
                case 2 -> { // AI Part 2: Information Exchange
                    List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
                        partId, com.us.aivstep.enums.flyer.EFlyerQuestionType.S);
                    log.info("Part 2 - Found {} questions for partId={}", questions.size(), partId);
                    
                    List<String> questionsToAsk = new ArrayList<>();
                    List<QuestionAnswerPair> questionsToAnswer = new ArrayList<>();
                    
                    for (FlyerQuestion q : questions) {
                        List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(q.getId());
                        log.info("Part 2 - Question id={}, text='{}', answersCount={}", 
                            q.getId(), q.getQuestionText(), answers.size());
                        if (answers.isEmpty()) {
                            questionsToAsk.add(q.getQuestionText());
                        } else {
                            questionsToAnswer.add(QuestionAnswerPair.builder()
                                .question(q.getQuestionText())
                                .expectedAnswer(answers.get(0).getContent())
                                .build());
                        }
                    }
                    
                    // If questionsToAsk is empty but AI requires at least 1,
                    // use all question texts as questionsToAsk
                    if (questionsToAsk.isEmpty() && !questions.isEmpty()) {
                        log.info("Part 2 - No questionsToAsk found, using all question texts as fallback");
                        questionsToAsk = questions.stream()
                            .map(FlyerQuestion::getQuestionText)
                            .collect(Collectors.toList());
                    }
                    
                    log.info("Part 2 AI - questionsToAsk count={}, content={}", 
                        questionsToAsk.size(), questionsToAsk);
                    for (QuestionAnswerPair pair : questionsToAnswer) {
                        log.info("Part 2 AI - questionsToAnswer: question='{}', expectedAnswer='{}'", 
                            pair.getQuestion(), pair.getExpectedAnswer());
                    }
                    
                    String eventName = (part.getTranscript() != null && !part.getTranscript().isBlank())
                        ? part.getTranscript()
                        : "Information Exchange";
                    
                    final List<String> finalQuestionsToAsk = questionsToAsk;
                    Part2Response response = aiServiceClient.callWithFallback(
                        "flyers-speaking", provider -> aiServiceClient.assessFlyerSpeakingPart2(
                            finalAudioBytes, audioFilename, eventName, finalQuestionsToAsk, questionsToAnswer, provider));
                    aiScore = response.getScore();
                    aiReviewJson = objectMapper.writeValueAsString(response);
                }
                case 3 -> { // AI Part 3: Picture Story — send picture images
                    String storyTitle = (part.getTranscript() != null && !part.getTranscript().isBlank())
                        ? part.getTranscript()
                        : "Picture Story";
                    
                    List<byte[]> pictureImages = new ArrayList<>();
                    
                    // Primary: part-level imageUrl (JSON array of URLs, same pattern as Part 1)
                    if (part.getImageUrl() != null && !part.getImageUrl().isBlank()) {
                        try {
                            List<String> imageUrls = objectMapper.readValue(
                                part.getImageUrl(),
                                objectMapper.getTypeFactory().constructCollectionType(List.class, String.class)
                            );
                            log.info("Part 3 - Parsed {} image URLs from part.imageUrl", imageUrls.size());
                            for (String imgUrl : imageUrls) {
                                byte[] imgBytes = fetchImageAsBytes(imgUrl);
                                if (imgBytes != null) {
                                    pictureImages.add(imgBytes);
                                    log.info("Part 3 - Fetched image: url={}, size={} bytes", imgUrl, imgBytes.length);
                                }
                            }
                        } catch (Exception e) {
                            // Not a JSON array — treat as single URL
                            log.warn("Part 3 - imageUrl is not JSON array, treating as single URL: {}", part.getImageUrl());
                            byte[] imgBytes = fetchImageAsBytes(part.getImageUrl());
                            if (imgBytes != null) {
                                pictureImages.add(imgBytes);
                            }
                        }
                    }
                    
                    // Fallback: question-level imageUrl
                    if (pictureImages.isEmpty()) {
                        List<FlyerQuestion> qs = questionRepository.findByPartIdAndType(
                            partId, com.us.aivstep.enums.flyer.EFlyerQuestionType.S);
                        log.info("Part 3 - Fallback to question imageUrls, found {} questions", qs.size());
                        for (FlyerQuestion q : qs) {
                            if (q.getImageUrl() != null && !q.getImageUrl().isBlank()) {
                                byte[] imgBytes = fetchImageAsBytes(q.getImageUrl());
                                if (imgBytes != null) {
                                    pictureImages.add(imgBytes);
                                }
                            }
                        }
                    }
                    
                    log.info("Part 3 - Total picture images collected: {}", pictureImages.size());
                    
                    Part3Response response = aiServiceClient.callWithFallback(
                        "flyers-speaking", provider -> aiServiceClient.assessFlyerSpeakingPart3(
                            finalAudioBytes, audioFilename, storyTitle, pictureImages, provider));
                    aiScore = response.getScore();
                    aiReviewJson = objectMapper.writeValueAsString(response);
                }
                case 4 -> { // AI Part 4: Personal Questions
                    List<FlyerQuestion> questions = questionRepository.findByPartIdAndType(
                        partId, com.us.aivstep.enums.flyer.EFlyerQuestionType.S);
                    List<String> questionTexts = questions.stream()
                        .map(FlyerQuestion::getQuestionText)
                        .collect(Collectors.toList());
                    
                    Part4Response response = aiServiceClient.callWithFallback(
                        "flyers-speaking", provider -> aiServiceClient.assessFlyerSpeakingPart4(
                            finalAudioBytes, audioFilename, questionTexts, provider));
                    aiScore = response.getScore();
                    aiReviewJson = objectMapper.writeValueAsString(response);
                }
                default -> throw new IllegalArgumentException("Invalid AI part number: " + aiPartNum);
            }

            // 4. Save result
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(audioAccessUrl)
                .score(BigDecimal.valueOf(aiScore != null ? aiScore : 1.0).setScale(2, RoundingMode.HALF_UP))
                .review(aiReviewJson)
                .type(EFlyerSkill.S)
                .build();
            partAnswerRepository.save(answerEntity);
            
            return SubmitFlyerSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .scored(true)
                .score(aiScore != null ? aiScore : 1.0)
                .review(aiReviewJson)
                .build();

        } catch (Exception e) {
            log.error("Error scoring speaking part with AI: partId={}", partAnswer.getPartId(), e);
            UserFlyerPartAnswer answerEntity = UserFlyerPartAnswer.builder()
                .sectionHistory(history)
                .partId(partAnswer.getPartId())
                .answer(audioAccessUrl)
                .score(BigDecimal.ONE)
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
    }

    /**
     * Fetch an image from a URL and return its raw bytes.
     * Used for Part 1 (Find Differences) to send images as multipart files.
     */
    private byte[] fetchImageAsBytes(String imageUrl) {
        if (imageUrl == null || imageUrl.isBlank()) {
            return null;
        }
        try {
            // If it's a data URI, decode the base64 portion
            if (imageUrl.startsWith("data:")) {
                String base64 = imageUrl.contains(",") ? imageUrl.split(",")[1] : imageUrl;
                return java.util.Base64.getDecoder().decode(base64);
            }
            // If it's a relative path, prepend storage base URL
            String fullUrl = imageUrl;
            if (!imageUrl.startsWith("http")) {
                String storageBase = aiServiceProperties.getStorageBaseUrl();
                if (storageBase != null && !storageBase.isBlank()) {
                    fullUrl = storageBase.replaceAll("/$", "") + "/" + imageUrl;
                }
            }
            java.net.URL url = new java.net.URL(fullUrl);
            try (java.io.InputStream is = url.openStream()) {
                return is.readAllBytes();
            }
        } catch (Exception e) {
            log.warn("Failed to fetch image bytes from URL: {}", imageUrl, e);
            return null;
        }
    }

    /**
     * Get file extension from MIME type for audio files.
     */
    private String getExtensionFromMimeType(String mimeType) {
        if (mimeType == null) return "webm";
        String normalized = mimeType.toLowerCase(Locale.ROOT).trim();
        int codecIndex = normalized.indexOf(';');
        if (codecIndex > 0) {
            normalized = normalized.substring(0, codecIndex).trim();
        }

        return switch (normalized) {
            case "audio/mp3", "audio/mpeg", "audio/mpeg3", "audio/x-mp3", "audio/mpg" -> "mp3";
            case "audio/wav", "audio/wave", "audio/x-wav" -> "wav";
            case "audio/webm", "video/webm" -> "webm";
            case "audio/ogg", "audio/opus", "application/ogg" -> "ogg";
            case "audio/m4a", "audio/mp4", "audio/x-m4a", "audio/mp4a-latm" -> "m4a";
            case "audio/aac", "audio/x-aac" -> "aac";
            case "audio/3gp", "audio/3gpp", "audio/3gpp2" -> "3gp";
            case "audio/amr", "audio/amr-wb" -> "amr";
            default -> "webm";
        };
    }

    private String resolveAudioMimeType(String audioMimeType, String rawAudioBase64) {
        String normalizedRequestMimeType = normalizeAudioMimeType(audioMimeType);
        if (isKnownAudioMimeType(normalizedRequestMimeType)) {
            return normalizedRequestMimeType;
        }

        String dataUriMimeType = normalizeAudioMimeType(extractDataUriMimeType(rawAudioBase64));
        if (isKnownAudioMimeType(dataUriMimeType)) {
            return dataUriMimeType;
        }

        String detectedMimeType = detectAudioMimeTypeFromBase64(rawAudioBase64);
        if (detectedMimeType != null) {
            return detectedMimeType;
        }

        return "audio/mpeg";
    }

    private String normalizeAudioMimeType(String mimeType) {
        if (mimeType == null || mimeType.isBlank()) {
            return "audio/mpeg";
        }

        String normalized = mimeType.toLowerCase(Locale.ROOT).trim();
        int codecIndex = normalized.indexOf(';');
        if (codecIndex > 0) {
            normalized = normalized.substring(0, codecIndex).trim();
        }

        return switch (normalized) {
            case "audio/mp3", "audio/mpeg", "audio/mpeg3", "audio/x-mp3", "audio/mpg" -> "audio/mpeg";
            case "audio/wav", "audio/wave", "audio/x-wav" -> "audio/wav";
            case "audio/webm", "video/webm", "audio/webm;codecs=opus" -> "audio/webm";
            case "audio/ogg", "audio/opus", "application/ogg" -> "audio/ogg";
            case "audio/m4a", "audio/mp4", "audio/x-m4a", "audio/mp4a-latm" -> "audio/mp4";
            case "audio/aac", "audio/x-aac" -> "audio/aac";
            case "audio/3gp", "audio/3gpp", "audio/3gpp2" -> "audio/3gpp";
            case "audio/amr", "audio/amr-wb" -> "audio/amr";
            default -> normalized;
        };
    }

    private boolean isKnownAudioMimeType(String mimeType) {
        return mimeType != null
            && !mimeType.isBlank()
            && !"application/octet-stream".equals(mimeType);
    }

    private String detectAudioMimeTypeFromBase64(String rawAudioBase64) {
        if (rawAudioBase64 == null || rawAudioBase64.isBlank()) {
            return null;
        }

        String base64 = rawAudioBase64;
        if (base64.contains(",")) {
            base64 = base64.substring(base64.indexOf(',') + 1);
        }

        try {
            byte[] decodedBytes = java.util.Base64.getDecoder().decode(base64);
            return detectAudioMimeTypeFromBytes(decodedBytes);
        } catch (IllegalArgumentException e) {
            log.warn("Unable to detect Flyer speaking audio MIME type from base64 payload", e);
            return null;
        }
    }

    private String detectAudioMimeTypeFromBytes(byte[] audioBytes) {
        if (audioBytes == null || audioBytes.length < 4) {
            return null;
        }

        if (hasAsciiPrefix(audioBytes, "RIFF") && audioBytes.length >= 12 && hasAsciiAt(audioBytes, 8, "WAVE")) {
            return "audio/wav";
        }
        if (hasAsciiPrefix(audioBytes, "ID3")) {
            return "audio/mpeg";
        }
        if (audioBytes[0] == (byte) 0xFF && audioBytes.length > 1) {
            int secondByte = audioBytes[1] & 0xFF;
            if (secondByte == 0xF1 || secondByte == 0xF9) {
                return "audio/aac";
            }
            if ((secondByte & 0xE0) == 0xE0) {
                return "audio/mpeg";
            }
        }
        if (hasAsciiPrefix(audioBytes, "OggS")) {
            return "audio/ogg";
        }
        if (audioBytes[0] == 0x1A && audioBytes[1] == 0x45 && (audioBytes[2] & 0xFF) == 0xDF && (audioBytes[3] & 0xFF) == 0xA3) {
            return "audio/webm";
        }
        if (hasAsciiPrefix(audioBytes, "#!AMR")) {
            return "audio/amr";
        }
        if (audioBytes.length >= 12 && hasAsciiAt(audioBytes, 4, "ftyp")) {
            String brand = new String(audioBytes, 8, 4, java.nio.charset.StandardCharsets.US_ASCII);
            if (brand.startsWith("3gp") || brand.startsWith("3g2")) {
                return "audio/3gpp";
            }
            return "audio/mp4";
        }

        return null;
    }

    private boolean hasAsciiPrefix(byte[] data, String value) {
        return hasAsciiAt(data, 0, value);
    }

    private boolean hasAsciiAt(byte[] data, int offset, String value) {
        if (data.length < offset + value.length()) {
            return false;
        }
        for (int index = 0; index < value.length(); index++) {
            if ((byte) value.charAt(index) != data[offset + index]) {
                return false;
            }
        }
        return true;
    }

    private String extractDataUriMimeType(String rawAudioBase64) {
        if (rawAudioBase64 == null || !rawAudioBase64.startsWith("data:")) {
            return null;
        }

        int semicolonIndex = rawAudioBase64.indexOf(';');
        if (semicolonIndex <= 5) {
            return null;
        }

        return rawAudioBase64.substring(5, semicolonIndex);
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
            
            // Each section score is now the shield value (1-5)
            // Full test score = sum of shields across sections (max 15)
            for (FlyerSectionHistory sh : sectionHistories) {
                if (sh.getScore() != null) {
                    totalScore = totalScore.add(sh.getScore());
                    scoredCount++;
                }
            }
            
            // Use total score instead of average for Flyers
            BigDecimal finalScore = scoredCount > 0 ? totalScore : null;
            
            fullTest.setStatus(ETestStatus.COMPLETED);
            fullTest.setEndTime(LocalDateTime.now());
            fullTest.setScore(finalScore);
            fullTestHistoryRepository.save(fullTest);
            
            log.info("Auto-completed full Flyer test: id={}, score={}", fullTest.getId(), finalScore);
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
        
        FlyerSectionHistory savedHistory = sectionHistoryRepository.save(history);
        
        // Increment section attempt count on start
        section.setAttemptCount((section.getAttemptCount() == null ? 0 : section.getAttemptCount()) + 1);
        sectionRepository.save(section);
        
        return savedHistory;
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

        // For example questions (questionNumber == 0), include the correct answer ID and content
        Long correctAnswerId = null;
        String correctAnswerContent = null;
        if (Integer.valueOf(0).equals(question.getQuestionNumber())) {
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(question.getId());
            if (correctAnswer != null) {
                correctAnswerId = correctAnswer.getId();
                correctAnswerContent = correctAnswer.getContent();
            }
        }
        
        return StartFlyerListeningPracticeResponse.ListeningQuestion.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(answerChoices)
            .correctAnswerId(correctAnswerId)
            .correctAnswerContent(correctAnswerContent)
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
        // Exclude answers that belong to MCQ questions (questions with multiple answers)
        List<StartFlyerReadingWritingPracticeResponse.AnswerChoice> partAnswerChoices = null;
        if (isPoolAnswerType) {
            List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
            
            // Find question IDs that have multiple answers (MCQ questions like Part 3's last question)
            Map<Long, Long> questionAnswerCounts = partAnswers.stream()
                .filter(a -> a.getQuestion() != null)
                .collect(Collectors.groupingBy(
                    a -> a.getQuestion().getId(),
                    Collectors.counting()
                ));
            
            // Filter out answers that belong to MCQ questions (questions with > 1 answer)
            partAnswerChoices = partAnswers.stream()
                .filter(a -> {
                    if (a.getQuestion() == null) {
                        // Distractors (no question_id) - include in pool
                        return true;
                    }
                    Long questionId = a.getQuestion().getId();
                    Long count = questionAnswerCounts.getOrDefault(questionId, 0L);
                    // Include only if question has exactly 1 answer (fill-in-blank correct answer)
                    return count == 1;
                })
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
                .map(q -> buildReadingWritingQuestion(q, isMcqType, isPoolAnswerType))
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
     * Part 4: all questions are MCQ type with answer choices.
     * Part 3: last question (choose best name for story) is MCQ with multiple answers,
     * other questions are fill-in-blank using part-level answer pool.
     */
    private StartFlyerReadingWritingPracticeResponse.ReadingWritingQuestion buildReadingWritingQuestion(
            FlyerQuestion question, boolean isMcqType, boolean isPoolAnswerType) {
        
        List<StartFlyerReadingWritingPracticeResponse.AnswerChoice> answerChoices = null;
        
        if (isMcqType) {
            // Part 4: all questions are MCQ
            List<FlyerPartAnswer> answers = flyerAnswerRepository.findByQuestionId(question.getId());
            answerChoices = answers.stream()
                .map(a -> StartFlyerReadingWritingPracticeResponse.AnswerChoice.builder()
                    .answerId(a.getId())
                    .content(a.getContent())
                    .imageUrl(a.getImageUrl())
                    .build())
                .collect(Collectors.toList());
        } else if (isPoolAnswerType) {
            // Part 1, 2, 3: check if this specific question has multiple answers (MCQ)
            // Part 3's last question is MCQ (choose best name for story)
            List<FlyerPartAnswer> questionAnswers = flyerAnswerRepository.findByQuestionId(question.getId());
            if (questionAnswers.size() > 1) {
                // This is an MCQ question within a pool-answer part (e.g., Part 3 last question)
                answerChoices = questionAnswers.stream()
                    .map(a -> StartFlyerReadingWritingPracticeResponse.AnswerChoice.builder()
                        .answerId(a.getId())
                        .content(a.getContent())
                        .imageUrl(a.getImageUrl())
                        .build())
                    .collect(Collectors.toList());
            }
            // If only 1 answer or no answer, it's a fill-in-blank question - no answerChoices needed
        }

        // For example questions (questionNumber == 0), include the correct answer ID and content
        Long correctAnswerId = null;
        String correctAnswerContent = null;
        if (Integer.valueOf(0).equals(question.getQuestionNumber())) {
            FlyerPartAnswer correctAnswer = flyerAnswerRepository.findByQuestionIdAndIsCorrectTrue(question.getId());
            if (correctAnswer != null) {
                correctAnswerId = correctAnswer.getId();
                correctAnswerContent = correctAnswer.getContent();
            }
        }
        
        return StartFlyerReadingWritingPracticeResponse.ReadingWritingQuestion.builder()
            .questionId(question.getId())
            .questionNumber(question.getQuestionNumber())
            .questionText(question.getQuestionText())
            .imageUrl(question.getImageUrl())
            .answerChoices(answerChoices)
            .correctAnswerId(correctAnswerId)
            .correctAnswerContent(correctAnswerContent)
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
            .transcript(part.getTranscript())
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
     * Build detailed result for Listening part with part entity provided directly.
     * Handles case where userAnswer is null (part was skipped).
     */
    private FlyerSectionPracticeResultResponse.PartResultDetail buildListeningPartResultWithPart(
            FlyerListeningPart part, UserFlyerPartAnswer userAnswer) {
        
        try {
            String partNumber = part.getPartNumber();
            boolean isMatchingType = isMatchingTypePart(partNumber);
            boolean isMcqType = isMcqTypePart(partNumber);
            
            // Parse user answer JSON (empty map if no answer)
            Map<String, String> answerMap = new java.util.HashMap<>();
            if (userAnswer != null && userAnswer.getAnswer() != null) {
                ObjectMapper mapper = new ObjectMapper();
                @SuppressWarnings("unchecked")
                Map<String, String> parsed = mapper.readValue(userAnswer.getAnswer(), Map.class);
                answerMap = parsed;
            }
            
            // Get all questions for this part (filtered by Listening type)
            List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(
                part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
            
            // Build part-level answer choices for matching type parts (Part 1, 3, 5)
            List<FlyerSectionPracticeResultResponse.AnswerChoice> partAnswerChoices = null;
            if (isMatchingType) {
                List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                    part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
                partAnswerChoices = partAnswers.stream()
                    .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                        .answerId(a.getId())
                        .content(a.getContent())
                        .imageUrl(a.getImageUrl())
                        .build())
                    .collect(Collectors.toList());
            }
            
            // Build question results for ALL questions
            List<FlyerSectionPracticeResultResponse.QuestionResultDetail> questionResults = new ArrayList<>();
            
            for (FlyerQuestion question : allQuestions) {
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
                
                // Build question-level answer choices for MCQ type parts (Part 4)
                List<FlyerSectionPracticeResultResponse.AnswerChoice> questionAnswerChoices = null;
                if (isMcqType) {
                    List<FlyerPartAnswer> questionAnswers = flyerAnswerRepository.findByQuestionId(question.getId());
                    questionAnswerChoices = questionAnswers.stream()
                        .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                            .answerId(a.getId())
                            .content(a.getContent())
                            .imageUrl(a.getImageUrl())
                            .build())
                        .collect(Collectors.toList());
                }
                
                questionResults.add(FlyerSectionPracticeResultResponse.QuestionResultDetail.builder()
                    .questionId(question.getId())
                    .questionNumber(question.getQuestionNumber())
                    .questionText(question.getQuestionText())
                    .imageUrl(question.getImageUrl())
                    .answerChoices(questionAnswerChoices)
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
                .transcript(part.getTranscript())
                .score(userAnswer != null && userAnswer.getScore() != null 
                    ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer != null ? userAnswer.getReview() : null)
                .questionResults(questionResults)
                .partAnswerChoices(partAnswerChoices)
                .build();
                
        } catch (Exception e) {
            log.error("Error building listening part result: {}", e.getMessage());
            return null;
        }
    }
    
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
            
            String partNumber = part.getPartNumber();
            boolean isMatchingType = isMatchingTypePart(partNumber);
            boolean isMcqType = isMcqTypePart(partNumber);
            
            // Parse user answer JSON
            ObjectMapper mapper = new ObjectMapper();
            @SuppressWarnings("unchecked")
            Map<String, String> answerMap = mapper.readValue(userAnswer.getAnswer(), Map.class);
            
            // Get all questions for this part (filtered by Listening type)
            List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(
                partId, com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
            
            // Build part-level answer choices for matching type parts (Part 1, 3, 5)
            List<FlyerSectionPracticeResultResponse.AnswerChoice> partAnswerChoices = null;
            if (isMatchingType) {
                List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                    part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.L);
                partAnswerChoices = partAnswers.stream()
                    .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                        .answerId(a.getId())
                        .content(a.getContent())
                        .imageUrl(a.getImageUrl())
                        .build())
                    .collect(Collectors.toList());
            }
            
            // Build question results for ALL questions (including unanswered)
            List<FlyerSectionPracticeResultResponse.QuestionResultDetail> questionResults = new ArrayList<>();
            
            for (FlyerQuestion question : allQuestions) {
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
                
                // Build question-level answer choices for MCQ type parts (Part 4)
                List<FlyerSectionPracticeResultResponse.AnswerChoice> questionAnswerChoices = null;
                if (isMcqType) {
                    List<FlyerPartAnswer> questionAnswers = flyerAnswerRepository.findByQuestionId(question.getId());
                    questionAnswerChoices = questionAnswers.stream()
                        .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                            .answerId(a.getId())
                            .content(a.getContent())
                            .imageUrl(a.getImageUrl())
                            .build())
                        .collect(Collectors.toList());
                }
                
                questionResults.add(FlyerSectionPracticeResultResponse.QuestionResultDetail.builder()
                    .questionId(question.getId())
                    .questionNumber(question.getQuestionNumber())
                    .questionText(question.getQuestionText())
                    .imageUrl(question.getImageUrl())
                    .answerChoices(questionAnswerChoices)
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
                .transcript(part.getTranscript())
                .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer.getReview())
                .questionResults(questionResults)
                .partAnswerChoices(partAnswerChoices)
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
            
            String partNumber = part.getPartNumber();
            
            // Part 7 is a writing part - handle separately (answer is plain text, not JSON map)
            if (isRwWritingPart(partNumber)) {
                return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                    .partNumber(String.valueOf(part.getPartNumber()))
                    .partId(part.getId())
                    .content(part.getContent())
                    .imageUrl(part.getImageUrl())
                    .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                    .review(userAnswer.getReview())
                    .userAnswer(userAnswer.getAnswer())
                    .aiReview(parseReviewJson(userAnswer.getReview()))
                    .build();
            }
            
            boolean isPoolAnswerType = isRwPoolAnswerTypePart(partNumber); // Part 1, 2, 3
            boolean isMcqType = isRwMcqTypePart(partNumber);               // Part 4
            
            // Parse user answer JSON
            ObjectMapper mapper = new ObjectMapper();
            @SuppressWarnings("unchecked")
            Map<String, String> answerMap = mapper.readValue(userAnswer.getAnswer(), Map.class);
            
            // Get all questions for this part (filtered by RW type)
            List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(
                partId, com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
            
            // Build part-level answer choices for pool answer type parts (Part 1, 2, 3)
            List<FlyerSectionPracticeResultResponse.AnswerChoice> partAnswerChoices = null;
            if (isPoolAnswerType) {
                List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                    part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
                partAnswerChoices = partAnswers.stream()
                    .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                        .answerId(a.getId())
                        .content(a.getContent())
                        .imageUrl(a.getImageUrl())
                        .build())
                    .collect(Collectors.toList());
            }
            
            // Build question results for ALL questions (including unanswered)
            List<FlyerSectionPracticeResultResponse.QuestionResultDetail> questionResults = new ArrayList<>();
            
            for (FlyerQuestion question : allQuestions) {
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
                
                // Build question-level answer choices for MCQ type parts (Part 4)
                // Also for Part 3's last question (choose best name for story) which has multiple answers
                List<FlyerSectionPracticeResultResponse.AnswerChoice> questionAnswerChoices = null;
                List<FlyerPartAnswer> questionAnswers = flyerAnswerRepository.findByQuestionId(question.getId());
                if (isMcqType || (isPoolAnswerType && questionAnswers.size() > 1)) {
                    // Part 4 or Part 3's MCQ question (has multiple answers)
                    questionAnswerChoices = questionAnswers.stream()
                        .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                            .answerId(a.getId())
                            .content(a.getContent())
                            .imageUrl(a.getImageUrl())
                            .build())
                        .collect(Collectors.toList());
                }
                
                questionResults.add(FlyerSectionPracticeResultResponse.QuestionResultDetail.builder()
                    .questionId(question.getId())
                    .questionNumber(question.getQuestionNumber())
                    .questionText(question.getQuestionText())
                    .imageUrl(question.getImageUrl())
                    .answerChoices(questionAnswerChoices)
                    .userSelectedAnswerId(userSelectedAnswerId)
                    .userSelectedContent(userSelectedContent)
                    .correctAnswerId(correctAnswer != null ? correctAnswer.getId() : null)
                    .correctAnswerContent(correctAnswer != null ? correctAnswer.getContent() : null)
                    .isCorrect(isCorrect)
                    .build());
            }
            
            // Part 7 already handled above with early return
            
            return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                .partNumber(String.valueOf(part.getPartNumber()))
                .partId(part.getId())
                .content(part.getContent())
                .audioUrl(null)
                .imageUrl(part.getImageUrl())
                .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer.getReview())
                .questionResults(questionResults)
                .partAnswerChoices(partAnswerChoices)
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
                .aiReview(parseReviewJson(userAnswer.getReview()))
                .build();
                
        } catch (Exception e) {
            log.error("Error building speaking part result: {}", e.getMessage());
            return null;
        }
    }
    
    /**
     * Build detailed result for Reading Writing part with part entity provided directly.
     * Handles case where userAnswer is null (part was skipped).
     */
    private FlyerSectionPracticeResultResponse.PartResultDetail buildReadingWritingPartResultWithPart(
            FlyerReadingWritingPart part, UserFlyerPartAnswer userAnswer) {
        
        try {
            String partNumber = part.getPartNumber();
            
            // Part 7 is a writing part - handle separately (answer is plain text, not JSON map)
            if (isRwWritingPart(partNumber)) {
                return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                    .partNumber(String.valueOf(part.getPartNumber()))
                    .partId(part.getId())
                    .content(part.getContent())
                    .imageUrl(part.getImageUrl())
                    .score(userAnswer != null && userAnswer.getScore() != null 
                        ? userAnswer.getScore().doubleValue() : null)
                    .review(userAnswer != null ? userAnswer.getReview() : null)
                    .userAnswer(userAnswer != null ? userAnswer.getAnswer() : null)
                    .aiReview(userAnswer != null ? parseReviewJson(userAnswer.getReview()) : null)
                    .build();
            }
            
            boolean isPoolAnswerType = isRwPoolAnswerTypePart(partNumber);
            boolean isMcqType = isRwMcqTypePart(partNumber);
            
            // Parse user answer JSON (empty map if no answer)
            Map<String, String> answerMap = new java.util.HashMap<>();
            if (userAnswer != null && userAnswer.getAnswer() != null) {
                ObjectMapper mapper = new ObjectMapper();
                @SuppressWarnings("unchecked")
                Map<String, String> parsed = mapper.readValue(userAnswer.getAnswer(), Map.class);
                answerMap = parsed;
            }
            
            // Get all questions for this part (filtered by RW type)
            List<FlyerQuestion> allQuestions = questionRepository.findByPartIdAndType(
                part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
            
            // Build part-level answer choices for pool answer type parts (Part 1, 2, 3)
            List<FlyerSectionPracticeResultResponse.AnswerChoice> partAnswerChoices = null;
            if (isPoolAnswerType) {
                List<FlyerPartAnswer> partAnswers = flyerAnswerRepository.findByPartIdAndType(
                    part.getId(), com.us.aivstep.enums.flyer.EFlyerQuestionType.RW);
                partAnswerChoices = partAnswers.stream()
                    .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                        .answerId(a.getId())
                        .content(a.getContent())
                        .imageUrl(a.getImageUrl())
                        .build())
                    .collect(Collectors.toList());
            }
            
            // Build question results for ALL questions
            List<FlyerSectionPracticeResultResponse.QuestionResultDetail> questionResults = new ArrayList<>();
            
            for (FlyerQuestion question : allQuestions) {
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
                
                // Build question-level answer choices for MCQ type parts
                List<FlyerSectionPracticeResultResponse.AnswerChoice> questionAnswerChoices = null;
                List<FlyerPartAnswer> questionAnswers = flyerAnswerRepository.findByQuestionId(question.getId());
                if (isMcqType || (isPoolAnswerType && questionAnswers.size() > 1)) {
                    questionAnswerChoices = questionAnswers.stream()
                        .map(a -> FlyerSectionPracticeResultResponse.AnswerChoice.builder()
                            .answerId(a.getId())
                            .content(a.getContent())
                            .imageUrl(a.getImageUrl())
                            .build())
                        .collect(Collectors.toList());
                }
                
                questionResults.add(FlyerSectionPracticeResultResponse.QuestionResultDetail.builder()
                    .questionId(question.getId())
                    .questionNumber(question.getQuestionNumber())
                    .questionText(question.getQuestionText())
                    .imageUrl(question.getImageUrl())
                    .answerChoices(questionAnswerChoices)
                    .userSelectedAnswerId(userSelectedAnswerId)
                    .userSelectedContent(userSelectedContent)
                    .correctAnswerId(correctAnswer != null ? correctAnswer.getId() : null)
                    .correctAnswerContent(correctAnswer != null ? correctAnswer.getContent() : null)
                    .isCorrect(isCorrect)
                    .build());
            }
            
            // Part 7 already handled above with early return
            
            return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                .partNumber(String.valueOf(part.getPartNumber()))
                .partId(part.getId())
                .content(part.getContent())
                .audioUrl(null)
                .imageUrl(part.getImageUrl())
                .score(userAnswer != null && userAnswer.getScore() != null 
                    ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer != null ? userAnswer.getReview() : null)
                .questionResults(questionResults)
                .partAnswerChoices(partAnswerChoices)
                .build();
                
        } catch (Exception e) {
            log.error("Error building reading/writing part result: {}", e.getMessage());
            return null;
        }
    }
    
    /**
     * Build detailed result for Speaking part with part entity provided directly.
     * Handles case where userAnswer is null (part was skipped).
     */
    private FlyerSectionPracticeResultResponse.PartResultDetail buildSpeakingPartResultWithPart(
            FlyerSpeakingPart part, UserFlyerPartAnswer userAnswer) {
        
        try {
            return FlyerSectionPracticeResultResponse.PartResultDetail.builder()
                .partNumber(String.valueOf(part.getPartNumber()))
                .partId(part.getId())
                .content(null)
                .audioUrl(null)
                .imageUrl(part.getImageUrl())
                .score(userAnswer != null && userAnswer.getScore() != null 
                    ? userAnswer.getScore().doubleValue() : null)
                .review(userAnswer != null ? userAnswer.getReview() : null)
                .questionResults(null)
                .userAnswer(userAnswer != null ? userAnswer.getAnswer() : null)
                .aiReview(userAnswer != null ? parseReviewJson(userAnswer.getReview()) : null)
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
    
    /**
     * Resolve image URL to full URL with protocol.
     * If the URL is a relative path (doesn't start with http:// or https://),
     * prefix it with the storage base URL.
     */
    private String resolveImageUrl(String imageUrl) {
        if (imageUrl == null || imageUrl.isEmpty()) {
            return imageUrl;
        }
        
        // Already a full URL
        if (imageUrl.startsWith("http://") || imageUrl.startsWith("https://")) {
            return imageUrl;
        }
        
        // Get storage base URL
        String baseUrl = aiServiceProperties.getStorageBaseUrl();
        if (baseUrl == null || baseUrl.isEmpty()) {
            log.warn("Storage base URL is not configured. Image URL '{}' may not be accessible.", imageUrl);
            return imageUrl;
        }
        
        // Remove trailing slash from base URL
        if (baseUrl.endsWith("/")) {
            baseUrl = baseUrl.substring(0, baseUrl.length() - 1);
        }
        
        // Add leading slash to image URL if missing
        if (!imageUrl.startsWith("/")) {
            imageUrl = "/" + imageUrl;
        }
        
        return baseUrl + imageUrl;
    }
    
    /**
     * Calculate shields (1-5) from raw correct count based on Cambridge Flyers scale.
     * 
     * Listening (max 25 questions):
     * - 23-25: 5 shields
     * - 19-22: 4 shields
     * - 13-18: 3 shields
     * - 7-12: 2 shields
     * - 0-6: 1 shield
     * 
     * Reading & Writing (max 44 questions):
     * - 39-44: 5 shields
     * - 31-38: 4 shields
     * - 21-30: 3 shields
     * - 11-20: 2 shields
     * - 0-10: 1 shield
     */
    private int calculateShields(int correctCount, EFlyerSkill skill) {
        if (skill == EFlyerSkill.L) {
            // Listening scale (max 25)
            if (correctCount >= 23) return 5;
            if (correctCount >= 19) return 4;
            if (correctCount >= 13) return 3;
            if (correctCount >= 7) return 2;
            return 1;
        } else {
            // Reading & Writing scale (max 44)
            if (correctCount >= 39) return 5;
            if (correctCount >= 31) return 4;
            if (correctCount >= 21) return 3;
            if (correctCount >= 11) return 2;
            return 1;
        }
    }
    
    /**
     * Parse a review JSON string into a Java Object (Map) for proper JSON serialization.
     * Returns the raw string if parsing fails, or null if input is null.
     */
    private Object parseReviewJson(String reviewJson) {
        if (reviewJson == null || reviewJson.isBlank()) {
            return null;
        }
        try {
            return objectMapper.readValue(reviewJson, Object.class);
        } catch (JsonProcessingException e) {
            log.warn("Failed to parse review JSON, returning raw string: {}", e.getMessage());
            return reviewJson;
        }
    }
}
