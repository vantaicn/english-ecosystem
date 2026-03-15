package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.SpeakingAssessmentRequest;
import com.us.aivstep.dto.ai.SpeakingAssessmentResponse;
import com.us.aivstep.dto.ai.TaskRequest;
import com.us.aivstep.dto.ai.TaskResult;
import com.us.aivstep.dto.ai.WritingAssessmentRequest;
import com.us.aivstep.dto.ai.WritingAssessmentResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeHistoryItem;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeHistoryResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeResultResponse;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeResponse;
import com.us.aivstep.entity.MultipleChoiceQuestion;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.entity.User;
import com.us.aivstep.entity.UserVstepPartAnswer;
import com.us.aivstep.entity.VstepListeningPart;
import com.us.aivstep.entity.VstepReadingPart;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepSectionHistory;
import com.us.aivstep.entity.VstepSpeakingPart;
import com.us.aivstep.entity.VstepWritingPart;
import com.us.aivstep.enums.vstep.ETestStatus;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.MultipleChoiceQuestionRepository;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.repository.UserVstepPartAnswerRepository;
import com.us.aivstep.repository.VstepSectionHistoryRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepSpeakingPartRepository;
import com.us.aivstep.repository.VstepWritingPartRepository;
import com.us.aivstep.service.AudioStorageService;
import com.us.aivstep.service.VstepSectionPracticeService;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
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
 * Implementation of VstepSectionPracticeService.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class VstepSectionPracticeServiceImpl implements VstepSectionPracticeService {

    private final VstepSectionRepository sectionRepository;
    private final VstepSectionHistoryRepository sectionHistoryRepository;
    private final UserRepository userRepository;
    private final UserVstepPartAnswerRepository partAnswerRepository;
    private final MultipleChoiceQuestionRepository mcqRepository;
    private final com.us.aivstep.repository.FullVstepTestHistoryRepository fullTestHistoryRepository;
    private final ObjectMapper objectMapper;
    private final AiServiceClient aiServiceClient;
    private final AiServiceProperties aiServiceProperties;
    private final VstepWritingPartRepository writingPartRepository;
    private final VstepSpeakingPartRepository speakingPartRepository;
    private final TopicRepository topicRepository;
    private final AudioStorageService audioStorageService;
    private final com.us.aivstep.repository.VstepListeningPartTranscriptRepository transcriptRepository;

    @Override
    @Transactional
    public StartSectionPracticeResponse startPractice(
            StartSectionPracticeRequest request, Long userId) {
        
        log.info("Starting section practice: sectionId={}, userId={}, fullTestHistoryId={}", 
            request.getSectionId(), userId, request.getFullTestHistoryId());
        
        // Validate user
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        
        // Validate section
        VstepSection section = sectionRepository.findById(request.getSectionId())
            .orElseThrow(() -> new ResourceNotFoundException("Section not found"));
        
        // ==========================================================================================
        // VALIDATE FULL TEST HISTORY IF PROVIDED (New logic for full test practice integration)
        // ==========================================================================================
        com.us.aivstep.entity.FullVstepTestHistory fullTestHistory = null;
        
        if (request.getFullTestHistoryId() != null) {
            log.info("Validating fullTestHistoryId: {}", request.getFullTestHistoryId());
            
            // 1. Validate full test history exists
            fullTestHistory = fullTestHistoryRepository.findById(request.getFullTestHistoryId())
                .orElseThrow(() -> new ResourceNotFoundException(
                    "Full test history not found with ID: " + request.getFullTestHistoryId()));
            
            // 2. Validate ownership
            if (!fullTestHistory.getUser().getId().equals(userId)) {
                throw new IllegalStateException(
                    "Full test history does not belong to this user");
            }
            
            // 3. Validate full test status is IN_PROGRESS
            if (fullTestHistory.getStatus() != ETestStatus.IN_PROGRESS) {
                throw new IllegalStateException(
                    "Cannot start section practice: Full test is not in progress (status: " 
                        + fullTestHistory.getStatus() + ")");
            }
            
            // 4. Validate section belongs to the test of this full test history
            if (section.getTest() == null 
                || !section.getTest().getId().equals(fullTestHistory.getTest().getId())) {
                throw new IllegalStateException(
                    "Section does not belong to the test of this full test history");
            }
            
            
            // 5. Check if this section has ALREADY BEEN STARTED in this full test  
            // CRITICAL FIX: Check ANY status, not just COMPLETED (prevents duplicates)
            boolean alreadyStarted = sectionHistoryRepository
                .existsByFullTestHistoryIdAndSectionId(
                    request.getFullTestHistoryId(), 
                    request.getSectionId()
                );
            
            if (alreadyStarted) {
                throw new IllegalStateException(
                    "This section has already been started in this full test. "
                        + "Each section can only be attempted once per full test.");
            }
            
            log.info("Full test validation passed: section can be started");
        }
        
        // Create section history (this is our "session" for section practice)
        VstepSectionHistory history = VstepSectionHistory.builder()
            .user(user)
            .section(section)
            .fullTestHistory(fullTestHistory)  // Link to full test if provided
            .startTime(LocalDateTime.now())
            .status(ETestStatus.IN_PROGRESS)
            .build();
        
        history = sectionHistoryRepository.save(history);
        
        // Increment section attempt count on start
        section.setAttemptCount((section.getAttemptCount() == null ? 0 : section.getAttemptCount()) + 1);
        sectionRepository.save(section);
        
        log.info("Created section history: id={}, linked to fullTestHistory={}", 
            history.getId(), fullTestHistory != null ? fullTestHistory.getId() : "none");
        
        // Get parts information
        List<StartSectionPracticeResponse.PartSummary> partSummaries = 
            buildPartSummaries(section, request.getPartNumbers());
        
        return StartSectionPracticeResponse.builder()
            .historyId(history.getId())
            .sectionId(section.getId())
            .sectionName(section.getName())
            .skill(section.getSkill())
            .startTime(history.getStartTime())
            .durationMinutes(section.getDurationMinutes())
            .parts(partSummaries)
            .build();
    }

    
    @Override
    @Transactional
    public SubmitSectionPracticeResponse submitPractice(
            Long historyId, SubmitSectionPracticeRequest request, Long userId) {
        
        // Find history
        VstepSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        // Verify ownership
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to submit this session");
        }
        
        // Verify session is in progress
        if (history.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Practice session is not in progress");
        }
        
        VstepSection section = history.getSection();
        EVstepSkill skill = section.getSkill();
        
        // Determine if this is MCQ or Free Text based on skill
        boolean isMultipleChoice = (skill == EVstepSkill.L || skill == EVstepSkill.R);
        
        // ==========================================================================================
        // SPECIAL HANDLING FOR SPEAKING - Process all parts together with AI service
        // ==========================================================================================
        if (skill == EVstepSkill.S) {
            return submitSpeakingPractice(history, request, userId);
        }
        
        // ==========================================================================================
        // SPECIAL HANDLING FOR WRITING - Collect task results for new response structure
        // ==========================================================================================
        if (skill == EVstepSkill.W) {
            return submitWritingPractice(history, request, userId);
        }
        
        // ==========================================================================================
        // FIXED: Process ALL parts from section metadata, not just user-submitted parts
        // This ensures correct scoring even when user skips some parts
        // ==========================================================================================
        
        // Create map from submitted answers for quick lookup
        Map<Long, SubmitSectionPracticeRequest.PartAnswerRequest> submissionMap = 
            request.getPartAnswers() != null 
                ? request.getPartAnswers().stream()
                    .collect(Collectors.toMap(
                        SubmitSectionPracticeRequest.PartAnswerRequest::getPartId,
                        java.util.function.Function.identity(),
                        (existing, replacement) -> replacement))
                : Map.of();
        
        // Process answers and calculate scores
        List<SubmitSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
        final boolean hasUnscored = false;
        double totalScore = 0.0;
        int scoredParts = 0;
        int sectionTotalCorrect = 0;
        int sectionTotalQuestions = 0;
        
        if (skill == EVstepSkill.L) {
            // Process ALL Listening parts
            List<VstepListeningPart> allParts = section.getListeningParts();
            allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
            for (int i = 0; i < allParts.size(); i++) {
                VstepListeningPart part = allParts.get(i);
                int partNumber = i + 1;
                SubmitSectionPracticeRequest.PartAnswerRequest submission = 
                    submissionMap.get(part.getId());
                
                SubmitSectionPracticeResponse.PartResult partResult;
                if (submission != null && submission.getMcqAnswers() != null 
                        && !submission.getMcqAnswers().isEmpty()) {
                    partResult = scoreMultipleChoicePart(history, submission);
                } else {
                    // No submission for this part - create empty result
                    partResult = createEmptyMcqPartResult(history, part.getId(), partNumber, skill);
                }
                
                partResults.add(partResult);
                if (partResult.getScore() != null) {
                    totalScore += partResult.getScore();
                    scoredParts++;
                }
                if (partResult.getCorrectCount() != null) {
                    sectionTotalCorrect += partResult.getCorrectCount();
                }
                if (partResult.getTotalQuestions() != null) {
                    sectionTotalQuestions += partResult.getTotalQuestions();
                }
            }
        } else if (skill == EVstepSkill.R) {
            // Process ALL Reading parts
            List<VstepReadingPart> allParts = section.getReadingParts();
            allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
            for (int i = 0; i < allParts.size(); i++) {
                VstepReadingPart part = allParts.get(i);
                int partNumber = i + 1;
                SubmitSectionPracticeRequest.PartAnswerRequest submission = 
                    submissionMap.get(part.getId());
                
                SubmitSectionPracticeResponse.PartResult partResult;
                if (submission != null && submission.getMcqAnswers() != null 
                        && !submission.getMcqAnswers().isEmpty()) {
                    partResult = scoreMultipleChoicePart(history, submission);
                } else {
                    // No submission for this part - create empty result
                    partResult = createEmptyMcqPartResult(history, part.getId(), partNumber, skill);
                }
                
                partResults.add(partResult);
                if (partResult.getScore() != null) {
                    totalScore += partResult.getScore();
                    scoredParts++;
                }
                if (partResult.getCorrectCount() != null) {
                    sectionTotalCorrect += partResult.getCorrectCount();
                }
                if (partResult.getTotalQuestions() != null) {
                    sectionTotalQuestions += partResult.getTotalQuestions();
                }
            }
        }
        
        log.info("Section scoring complete: totalCorrect={}/{}, scoredParts={}", 
            sectionTotalCorrect, sectionTotalQuestions, scoredParts);
        
        // Calculate overall score
        Double overallScore = scoredParts > 0 ? totalScore / scoredParts : null;
        
        // Update history - NOW W/S will be COMPLETED too!
        history.setEndTime(request.getSubmitTime());
        history.setStatus(ETestStatus.COMPLETED);  // Always COMPLETED now
        if (overallScore != null) {
            history.setScore(BigDecimal.valueOf(overallScore).setScale(2, RoundingMode.HALF_UP));
        }
        
        sectionHistoryRepository.save(history);
        
        log.info("Submitted practice session {} for user {}, skill: {}, scored parts: {}/{}", 
            historyId, userId, skill, scoredParts, partResults.size());
        
        // ==========================================================================================
        // AUTO-COMPLETE FULL TEST IF ALL SECTIONS ARE DONE (New logic for full test practice)
        // ==========================================================================================
        if (history.getFullTestHistory() != null) {
            com.us.aivstep.entity.FullVstepTestHistory fullTestHistory = history.getFullTestHistory();
            
            log.info("Section is part of full test {}, checking if all sections completed", 
                fullTestHistory.getId());
            
            // Get all sections for this test
            List<VstepSection> allSections = sectionRepository.findByTestId(
                fullTestHistory.getTest().getId());
            
            // Count completed sections in this full test
            long completedCount = sectionHistoryRepository.countByFullTestHistoryIdAndStatus(
                fullTestHistory.getId(), ETestStatus.COMPLETED);
            
            log.info("Full test progress: {}/{} sections completed", completedCount, allSections.size());
            
            // If all sections are completed, mark full test as COMPLETED
            if (completedCount == allSections.size() && allSections.size() > 0) {
                // Calculate overall score from all section histories
                List<VstepSectionHistory> allSectionHistories = 
                    sectionHistoryRepository.findByFullTestHistoryIdOrderByStartTimeAsc(
                        fullTestHistory.getId());
                
                BigDecimal totalScoreFull = BigDecimal.ZERO;
                int scoredSections = 0;
                
                for (VstepSectionHistory sh : allSectionHistories) {
                    if (sh.getScore() != null) {
                        totalScoreFull = totalScoreFull.add(sh.getScore());
                        scoredSections++;
                    }
                }
                
                BigDecimal overallScoreFull = scoredSections > 0 
                    ? totalScoreFull.divide(BigDecimal.valueOf(scoredSections), 2, RoundingMode.HALF_UP)
                    : null;
                
                // Update full test history
                fullTestHistory.setStatus(ETestStatus.COMPLETED);
                fullTestHistory.setEndTime(LocalDateTime.now());
                fullTestHistory.setScore(overallScoreFull);
                fullTestHistoryRepository.save(fullTestHistory);
                
                log.info("AUTO-COMPLETED full test {}: all sections done, overall score: {}", 
                    fullTestHistory.getId(), overallScoreFull);
            }
        }
        
        // Check if full test is completed (signal for frontend)
        Boolean isFullTestCompleted = null;
        if (history.getFullTestHistory() != null) {
            com.us.aivstep.entity.FullVstepTestHistory fullTest = 
                fullTestHistoryRepository.findById(history.getFullTestHistory().getId())
                    .orElse(null);
            
            if (fullTest != null && fullTest.getStatus() == ETestStatus.COMPLETED) {
                isFullTestCompleted = true;
                log.info("Full test {} COMPLETED - frontend should call /result API", 
                    fullTest.getId());
            } else {
                isFullTestCompleted = false;
            }
        }
        
        return SubmitSectionPracticeResponse.builder()
            .historyId(history.getId())
            .status(history.getStatus().name())
            .submitTime(request.getSubmitTime())
            .partResults(partResults)
            .overallScore(overallScore)
            .reviewAvailable(!hasUnscored)
            .fullTestCompleted(isFullTestCompleted)
            .build();
    }
    
    /**
     * Special handler for Speaking practice submission.
     * Speaking requires all parts to be assessed together by AI service in a single call.
     */
    private SubmitSectionPracticeResponse submitSpeakingPractice(
            VstepSectionHistory history,
            SubmitSectionPracticeRequest request,
            Long userId) {
        
        VstepSection section = history.getSection();
        
        try {
            // Validate all parts have audio data
            for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
                if (partAnswer.getAudioBase64() == null || partAnswer.getAudioBase64().trim().isEmpty()) {
                    throw new IllegalArgumentException(
                        String.format("Audio data is required for speaking part %d", 
                            partAnswer.getPartNumber()));
                }
            }
            
            // Get all speaking parts to retrieve questions
            List<VstepSpeakingPart> speakingParts = speakingPartRepository.findBySectionId(section.getId());
            Map<Long, VstepSpeakingPart> partMap = speakingParts.stream()
                .collect(Collectors.toMap(VstepSpeakingPart::getId, p -> p));
            
            // Build AI request with all parts
            List<SpeakingAssessmentRequest.PartData> partsData = new ArrayList<>();
            Map<Long, String> resolvedAudioMimeTypes = new HashMap<>();
            
            for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
                VstepSpeakingPart speakingPart = partMap.get(partAnswer.getPartId());
                if (speakingPart == null) {
                    throw new ResourceNotFoundException("Speaking part not found: " + partAnswer.getPartId());
                }
                
                // Get topic/question text
                Topic topic = topicRepository.findById(speakingPart.getTopicId())
                    .orElseThrow(() -> new ResourceNotFoundException(
                        "Topic not found: " + speakingPart.getTopicId()));
                
                String questionText = speakingPart.getDescription() != null && !speakingPart.getDescription().isEmpty()
                    ? speakingPart.getDescription()
                    : topic.getName();
                
                // Clean audio base64 (remove data:audio/xxx;base64, prefix if present)
                String audioBase64 = partAnswer.getAudioBase64();
                if (audioBase64.contains(",")) {
                    audioBase64 = audioBase64.substring(audioBase64.indexOf(",") + 1);
                }
                
                // Determine and normalize audio MIME type for mobile/browser compatibility
                String audioMimeType = resolveAudioMimeType(
                    partAnswer.getAudioMimeType(),
                    partAnswer.getAudioBase64()
                );
                resolvedAudioMimeTypes.put(partAnswer.getPartId(), audioMimeType);

                log.info(
                    "VSTEP speaking audio payload: partNumber={}, partId={}, requestMimeType={}, dataUriMimeType={}, normalizedMimeType={}, detectedMimeTypeFromBytes={}, base64Length={}",
                    partAnswer.getPartNumber(),
                    partAnswer.getPartId(),
                    partAnswer.getAudioMimeType(),
                    extractDataUriMimeType(partAnswer.getAudioBase64()),
                    audioMimeType,
                    detectAudioMimeTypeFromBase64(partAnswer.getAudioBase64()),
                    audioBase64.length()
                );
                
                partsData.add(SpeakingAssessmentRequest.PartData.builder()
                    .audioBase64(audioBase64)
                    .audioMimeType(audioMimeType)
                    .part("Part " + partAnswer.getPartNumber())
                    .question(questionText)
                    .build());
            }
            
            // Build full request — provider from DB
            SpeakingAssessmentRequest aiRequest = SpeakingAssessmentRequest.builder()
                .partsData(partsData)
                .temperature(aiServiceProperties.getDefaultTemperature())
                .build();
            
            log.info("Calling AI service for speaking assessment: sectionId={}, parts={}", 
                section.getId(), partsData.size());
            
            // Call AI service with fallback
            SpeakingAssessmentResponse aiResponse = aiServiceClient.callWithFallback(
                "vstep-speaking", provider -> {
                    aiRequest.setProvider(provider);
                    return aiServiceClient.assessSpeaking(aiRequest);
                });
            
            // Convert response to JSON for storage
            String reviewJson = objectMapper.writeValueAsString(aiResponse);
            
            // Save individual part answers with their audio
            List<SubmitSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
            
            for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
                // Store audio file and get URL
                String audioFilePath = null;
                String audioAccessUrl = null;
                
                try {
                    audioFilePath = audioStorageService.storeAudioFile(
                        userId,
                        history.getId(),
                        partAnswer.getPartId(),
                        partAnswer.getAudioBase64(),
                        resolvedAudioMimeTypes.getOrDefault(partAnswer.getPartId(), partAnswer.getAudioMimeType())
                    );
                    
                    // Build audio access URL
                    audioAccessUrl = "uploads/" + audioFilePath;
                    
                    log.info("Stored audio file: {} with access URL: {}", audioFilePath, audioAccessUrl);
                } catch (IOException e) {
                    log.error("Failed to store audio file for part {}", partAnswer.getPartId(), e);
                    throw new RuntimeException("Failed to store audio file", e);
                }
                
                // Save the audio access URL as answer
                UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
                    .sectionHistory(history)
                    .answer(audioAccessUrl) // Store access URL directly in answer column
                    .type(EVstepSkill.S)
                    .partId(partAnswer.getPartId())
                    .score(BigDecimal.valueOf(aiResponse.getFinalScore())
                        .setScale(2, RoundingMode.HALF_UP))
                    .review(reviewJson) // Store full AI response
                    .build();
                
                partAnswerRepository.save(partAnswerEntity);
                
                // Build part result (all parts get same overall score for speaking)
                partResults.add(SubmitSectionPracticeResponse.PartResult.builder()
                    .partNumber(partAnswer.getPartNumber())
                    .partId(partAnswer.getPartId())
                    .score(aiResponse.getFinalScore())
                    .totalQuestions(1)
                    .scored(true)
                    .build());
            }
            
            // Update history with overall score
            history.setEndTime(request.getSubmitTime());
            history.setStatus(ETestStatus.COMPLETED);
            history.setScore(BigDecimal.valueOf(aiResponse.getFinalScore())
                .setScale(2, RoundingMode.HALF_UP));
            sectionHistoryRepository.save(history);
            
            log.info("Speaking AI assessment completed: sectionId={}, finalScore={}, bandLevel={}", 
                section.getId(), aiResponse.getFinalScore(), aiResponse.getBandLevel());
            
            // Auto-complete full test if all sections are done
            Boolean isFullTestCompleted = autoCompleteFullTestIfNeeded(history);
            
            // Build response with AI assessment details
            return SubmitSectionPracticeResponse.builder()
                .historyId(history.getId())
                .status(history.getStatus().name())
                .submitTime(request.getSubmitTime())
                .partResults(partResults)
                .overallScore(aiResponse.getFinalScore())
                .reviewAvailable(true)
                .fullTestCompleted(isFullTestCompleted)
                // Speaking-specific AI assessment details
                .speakingOverallScores(convertSpeakingOverallScores(aiResponse.getOverallScores()))
                .speakingPartObservations(convertSpeakingPartObservations(aiResponse.getPartObservations()))
                .bandLevel(aiResponse.getBandLevel())
                .strengths(aiResponse.getStrengths())
                .speakingErrors(aiResponse.getErrors())
                .improvements(aiResponse.getImprovements())
                .build();
                
        } catch (AiServiceClient.AiServiceException e) {
            log.error("AI service error for speaking assessment", e);
            // Fall back to saving without score
            return submitSpeakingWithoutScore(history, request, 
                "AI service temporarily unavailable: " + e.getMessage());
            
        } catch (JsonProcessingException e) {
            log.error("Error serializing AI response", e);
            return submitSpeakingWithoutScore(history, request, 
                "Error processing AI response");
            
        } catch (Exception e) {
            log.error("Unexpected error during AI speaking assessment", e);
            return submitSpeakingWithoutScore(history, request, 
                "Unexpected error during assessment");
        }
    }
    
    /**
     * Fallback handler for speaking submission when AI service fails.
     */
    private SubmitSectionPracticeResponse submitSpeakingWithoutScore(
            VstepSectionHistory history,
            SubmitSectionPracticeRequest request,
            String errorMessage) {
        
        List<SubmitSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
        
        for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
            // Save answer without score
            UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
                .sectionHistory(history)
                .answer(partAnswer.getAudioBase64())
                .type(EVstepSkill.S)
                .partId(partAnswer.getPartId())
                .review("Error: " + errorMessage)
                .build();
            
            partAnswerRepository.save(partAnswerEntity);
            
            partResults.add(SubmitSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .scored(false)
                .build());
        }
        
        // Update history status
        history.setEndTime(request.getSubmitTime());
        history.setStatus(ETestStatus.COMPLETED);
        sectionHistoryRepository.save(history);
        
        log.warn("Speaking submission saved without score: error={}", errorMessage);
        
        return SubmitSectionPracticeResponse.builder()
            .historyId(history.getId())
            .status(history.getStatus().name())
            .submitTime(request.getSubmitTime())
            .partResults(partResults)
            .reviewAvailable(false)
            .build();
    }

    /**
     * Resolve MIME type for speaking audio from explicit field or data URI prefix.
     */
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

    /**
     * Normalize common mobile/browser MIME aliases to canonical values.
     */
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
            byte[] audioBytes = java.util.Base64.getDecoder().decode(base64);
            return detectAudioMimeTypeFromBytes(audioBytes);
        } catch (IllegalArgumentException e) {
            log.warn("Unable to detect audio MIME type from base64 payload", e);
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
    
    /**
     * Convert AI service speaking overall scores to response format.
     */
    private Map<String, SubmitSectionPracticeResponse.SpeakingOverallScore> convertSpeakingOverallScores(
            Map<String, SpeakingAssessmentResponse.OverallScore> aiScores) {
        
        if (aiScores == null) {
            return null;
        }
        
        Map<String, SubmitSectionPracticeResponse.SpeakingOverallScore> result = new HashMap<>();
        
        aiScores.forEach((key, value) -> {
            if (value != null) {
                result.put(key, SubmitSectionPracticeResponse.SpeakingOverallScore.builder()
                    .score(value.getScore())
                    .comment(value.getComment())
                    .build());
            }
        });
        
        return result;
    }
    
    /**
     * Convert AI service speaking part observations to response format.
     */
    private List<SubmitSectionPracticeResponse.SpeakingPartObservation> convertSpeakingPartObservations(
            List<SpeakingAssessmentResponse.PartObservation> aiObservations) {
        
        if (aiObservations == null) {
            return null;
        }
        
        return aiObservations.stream()
            .map(obs -> SubmitSectionPracticeResponse.SpeakingPartObservation.builder()
                .part(obs.getPart())
                .keyObservations(obs.getKeyObservations())
                .build())
            .collect(Collectors.toList());
    }
    
    /**
     * Special handler for Writing practice submission.
     * Writing requires collecting task results for new response structure.
     */
    private SubmitSectionPracticeResponse submitWritingPractice(
            VstepSectionHistory history,
            SubmitSectionPracticeRequest request,
            Long userId) {
        
        VstepSection section = history.getSection();
        List<SubmitSectionPracticeResponse.WritingTaskResult> writingTaskResults = new ArrayList<>();
        List<SubmitSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
        
        double totalWeightedScore = 0.0;
        double totalWeight = 0.0;
        String overallBandLevel = null;
        
        try {
            // Validate all parts have text answers
            for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
                if (partAnswer.getFreeTextAnswer() == null || partAnswer.getFreeTextAnswer().trim().isEmpty()) {
                    throw new IllegalArgumentException(
                        String.format("Text answer is required for writing task %d", 
                            partAnswer.getPartNumber()));
                }
            }
            
            // Process each writing task
            for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
                String answerText = partAnswer.getFreeTextAnswer();
                
                // Get writing part to retrieve topic
                VstepWritingPart writingPart = writingPartRepository.findById(partAnswer.getPartId())
                    .orElseThrow(() -> new ResourceNotFoundException(
                        "Writing part not found: " + partAnswer.getPartId()));
                
                // Get topic name
                Topic topic = topicRepository.findById(writingPart.getTopicId())
                    .orElseThrow(() -> new ResourceNotFoundException(
                        "Topic not found: " + writingPart.getTopicId()));
                
                String topicText = topic.getName();
                if (writingPart.getDescription() != null && !writingPart.getDescription().isEmpty()) {
                    topicText = writingPart.getDescription();
                }
                
                // Build AI request - single task based on part number
                TaskRequest taskRequest = TaskRequest.builder()
                    .studentResponse(answerText)
                    .topic(topicText)
                    .build();
                
                WritingAssessmentRequest.WritingAssessmentRequestBuilder requestBuilder = 
                    WritingAssessmentRequest.builder()
                        .temperature(aiServiceProperties.getDefaultTemperature());
                
                // Determine if this is task 1 or task 2 based on part number
                if (partAnswer.getPartNumber() == 1) {
                    requestBuilder.task1(taskRequest);
                } else {
                    requestBuilder.task2(taskRequest);
                }
                
                WritingAssessmentRequest aiRequest = requestBuilder.build();
                
                log.info("Calling AI service for writing assessment: partId={}, partNumber={}", 
                    partAnswer.getPartId(), partAnswer.getPartNumber());
                
                // Call AI service with fallback
                WritingAssessmentResponse aiResponse = aiServiceClient.callWithFallback(
                    "vstep-writing", provider -> {
                        aiRequest.setProvider(provider);
                        return aiServiceClient.assessWriting(aiRequest);
                    });
                
                // Get the result for the specific task
                TaskResult taskResult = partAnswer.getPartNumber() == 1 
                    ? aiResponse.getTask1Result() 
                    : aiResponse.getTask2Result();
                
                if (taskResult == null) {
                    throw new IllegalStateException(
                        "AI service did not return result for task " + partAnswer.getPartNumber());
                }
                
                // Convert task result to JSON for review field
                String reviewJson = objectMapper.writeValueAsString(taskResult);
                
                // Save answer with AI score and review
                UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
                    .sectionHistory(history)
                    .answer(answerText)
                    .type(EVstepSkill.W)
                    .partId(partAnswer.getPartId())
                    .score(BigDecimal.valueOf(taskResult.getFinalScore())
                        .setScale(2, RoundingMode.HALF_UP))
                    .review(reviewJson)
                    .build();
                
                partAnswerRepository.save(partAnswerEntity);
                
                log.info("AI assessment completed: partId={}, score={}, bandLevel={}", 
                    partAnswer.getPartId(), taskResult.getFinalScore(), taskResult.getBandLevel());
                
                // Build WritingTaskResult for new structure
                SubmitSectionPracticeResponse.WritingTaskResult writingTask = 
                    SubmitSectionPracticeResponse.WritingTaskResult.builder()
                        .taskType(taskResult.getTaskType())
                        .wordCount(taskResult.getWordCount())
                        .detailedScores(convertToScoreDetailMap(taskResult.getScores()))
                        .finalScore(taskResult.getFinalScore())
                        .weightedScore(taskResult.getWeightedScore())
                        .weight(taskResult.getWeight())
                        .bandLevel(taskResult.getBandLevel())
                        .strengths(taskResult.getStrengths())
                        .improvements(taskResult.getImprovements())
                        .advice(taskResult.getAdvice())
                        .build();
                
                writingTaskResults.add(writingTask);
                
                // Accumulate for overall calculation
                if (taskResult.getWeightedScore() != null && taskResult.getWeight() != null) {
                    totalWeightedScore += taskResult.getWeightedScore();
                    totalWeight += taskResult.getWeight();
                }
                
                // Use the overall band level from the response if available
                if (aiResponse.getOverallBandLevel() != null) {
                    overallBandLevel = aiResponse.getOverallBandLevel();
                } else if (taskResult.getBandLevel() != null) {
                    overallBandLevel = taskResult.getBandLevel(); // fallback to task level
                }
                
                // BACKWARD COMPATIBILITY: Also populate deprecated PartResult fields
                partResults.add(SubmitSectionPracticeResponse.PartResult.builder()
                    .partNumber(partAnswer.getPartNumber())
                    .partId(partAnswer.getPartId())
                    .score(taskResult.getFinalScore())
                    .totalQuestions(1)
                    .scored(true)
                    .build());
            }
            
            // Calculate overall writing score
            Double writingOverallScore = totalWeight > 0 ? totalWeightedScore / totalWeight : null;
            
            // Update history with overall score
            history.setEndTime(request.getSubmitTime());
            history.setStatus(ETestStatus.COMPLETED);
            if (writingOverallScore != null) {
                history.setScore(BigDecimal.valueOf(writingOverallScore)
                    .setScale(2, RoundingMode.HALF_UP));
            }
            sectionHistoryRepository.save(history);
            
            log.info("Writing AI assessment completed: sectionId={}, overallScore={}, bandLevel={}", 
                section.getId(), writingOverallScore, overallBandLevel);
            
            // Auto-complete full test if all sections are done
            Boolean isFullTestCompleted = autoCompleteFullTestIfNeeded(history);
            
            // Build response with new Writing-specific fields
            return SubmitSectionPracticeResponse.builder()
                .historyId(history.getId())
                .status(history.getStatus().name())
                .submitTime(request.getSubmitTime())
                .partResults(partResults)  // Deprecated, but kept for backward compatibility
                .overallScore(writingOverallScore)
                .reviewAvailable(true)
                .fullTestCompleted(isFullTestCompleted)
                // NEW: Writing-specific fields
                .writingTaskResults(writingTaskResults)
                .writingBandLevel(overallBandLevel)
                .writingOverallScore(writingOverallScore)
                .build();
                
        } catch (AiServiceClient.AiServiceException e) {
            log.error("AI service error for writing assessment", e);
            return submitWritingWithoutScore(history, request, 
                "AI service temporarily unavailable: " + e.getMessage());
            
        } catch (JsonProcessingException e) {
            log.error("Error serializing AI response", e);
            return submitWritingWithoutScore(history, request, 
                "Error processing AI response");
            
        } catch (Exception e) {
            log.error("Unexpected error during AI writing assessment", e);
            return submitWritingWithoutScore(history, request, 
                "Unexpected error during assessment");
        }
    }
    
    /**
     * Fallback handler for writing submission when AI service fails.
     */
    private SubmitSectionPracticeResponse submitWritingWithoutScore(
            VstepSectionHistory history,
            SubmitSectionPracticeRequest request,
            String errorMessage) {
        
        List<SubmitSectionPracticeResponse.PartResult> partResults = new ArrayList<>();
        
        for (SubmitSectionPracticeRequest.PartAnswerRequest partAnswer : request.getPartAnswers()) {
            // Save answer without score
            UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
                .sectionHistory(history)
                .answer(partAnswer.getFreeTextAnswer())
                .type(EVstepSkill.W)
                .partId(partAnswer.getPartId())
                .review("Error: " + errorMessage)
                .build();
            
            partAnswerRepository.save(partAnswerEntity);
            
            partResults.add(SubmitSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .totalQuestions(1)
                .scored(false)
                .build());
        }
        
        // Update history status
        history.setEndTime(request.getSubmitTime());
        history.setStatus(ETestStatus.COMPLETED);
        sectionHistoryRepository.save(history);
        
        log.warn("Writing submission saved without score: error={}", errorMessage);
        
        return SubmitSectionPracticeResponse.builder()
            .historyId(history.getId())
            .status(history.getStatus().name())
            .submitTime(request.getSubmitTime())
            .partResults(partResults)
            .reviewAvailable(false)
            .build();
    }
    
    private Boolean autoCompleteFullTestIfNeeded(VstepSectionHistory history) {
        if (history.getFullTestHistory() == null) {
            return null;
        }
        
        com.us.aivstep.entity.FullVstepTestHistory fullTestHistory = history.getFullTestHistory();
        
        log.info("Section is part of full test {}, checking if all sections completed", 
            fullTestHistory.getId());
        
        // Get all sections for this test
        List<VstepSection> allSections = sectionRepository.findByTestId(
            fullTestHistory.getTest().getId());
        
        // Count completed sections in this full test
        long completedCount = sectionHistoryRepository.countByFullTestHistoryIdAndStatus(
            fullTestHistory.getId(), ETestStatus.COMPLETED);
        
        log.info("Full test progress: {}/{} sections completed", completedCount, allSections.size());
        
        // If all sections are completed, mark full test as COMPLETED
        if (completedCount == allSections.size() && allSections.size() > 0) {
            // Calculate overall score from all section histories
            List<VstepSectionHistory> allSectionHistories = 
                sectionHistoryRepository.findByFullTestHistoryIdOrderByStartTimeAsc(
                    fullTestHistory.getId());
            
            BigDecimal totalScore = BigDecimal.ZERO;
            int scoredSections = 0;
            
            for (VstepSectionHistory sh : allSectionHistories) {
                if (sh.getScore() != null) {
                    totalScore = totalScore.add(sh.getScore());
                    scoredSections++;
                }
            }
            
            BigDecimal overallScore = scoredSections > 0 
                ? totalScore.divide(BigDecimal.valueOf(scoredSections), 2, RoundingMode.HALF_UP)
                : null;
            
            // Update full test history to COMPLETED
            fullTestHistory.setStatus(ETestStatus.COMPLETED);
            fullTestHistory.setEndTime(LocalDateTime.now());
            fullTestHistory.setScore(overallScore);
            fullTestHistoryRepository.save(fullTestHistory);
            
            log.info("AUTO-COMPLETED full test {}: all sections done, overall score: {}", 
                fullTestHistory.getId(), overallScore);
            return true;
        }
        
        return false;
    }

    @Override
    public SectionPracticeResultResponse getDetailedResults(Long historyId, Long userId) {
        
        // Find history
        VstepSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice history not found"));
        
        // Verify ownership
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to view this history");
        }
        
        VstepSection section = history.getSection();
        EVstepSkill skill = section.getSkill();
        
        // Get user's answers
        List<UserVstepPartAnswer> userAnswers = partAnswerRepository
            .findBySectionHistoryId(historyId);
        
        // Build maps for part-level content
        Map<Long, String> partPassages = new HashMap<>();
        Map<Long, String> partAudioUrls = new HashMap<>();
        
        if (skill == EVstepSkill.R) {
            section.getReadingParts().forEach(part -> 
                partPassages.put(part.getId(), part.getPassage()));
        } else if (skill == EVstepSkill.L) {
            section.getListeningParts().forEach(part -> 
                partAudioUrls.put(part.getId(), part.getAudioUrl()));
        }
        
        // ==========================================================================================
        // FIXED: Create map from user answers for lookup by partId
        // Then iterate through ALL parts from section metadata (not just user answers)
        // ==========================================================================================
        Map<Long, UserVstepPartAnswer> userAnswersByPartId = userAnswers.stream()
            .filter(ua -> ua.getPartId() != null)
            .collect(Collectors.toMap(UserVstepPartAnswer::getPartId, ua -> ua, (a, b) -> a));
        
        // Build parts with questions, answers, and reviews for ALL parts
        List<SectionPracticeResultResponse.PartResult> partResults = new ArrayList<>();
        
        switch (skill) {
            case L -> {
                List<VstepListeningPart> allParts = section.getListeningParts();
                allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < allParts.size(); i++) {
                    VstepListeningPart part = allParts.get(i);
                    UserVstepPartAnswer userAnswer = userAnswersByPartId.get(part.getId());
                    SectionPracticeResultResponse.PartResult result = 
                        buildListeningPartResult(part, userAnswer, i + 1, section);
                    if (result != null) {
                        partResults.add(result);
                    }
                }
            }
            case R -> {
                List<VstepReadingPart> allParts = section.getReadingParts();
                allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < allParts.size(); i++) {
                    VstepReadingPart part = allParts.get(i);
                    UserVstepPartAnswer userAnswer = userAnswersByPartId.get(part.getId());
                    SectionPracticeResultResponse.PartResult result = 
                        buildReadingPartResult(part, userAnswer, i + 1, section);
                    if (result != null) {
                        partResults.add(result);
                    }
                }
            }
            case W -> {
                List<VstepWritingPart> allParts = section.getWritingParts();
                allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < allParts.size(); i++) {
                    VstepWritingPart part = allParts.get(i);
                    UserVstepPartAnswer userAnswer = userAnswersByPartId.get(part.getId());
                    SectionPracticeResultResponse.PartResult result = 
                        buildWritingPartResult(part, userAnswer, i + 1);
                    if (result != null) {
                        partResults.add(result);
                    }
                }
            }
            case S -> {
                List<VstepSpeakingPart> allParts = section.getSpeakingParts();
                allParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < allParts.size(); i++) {
                    VstepSpeakingPart part = allParts.get(i);
                    UserVstepPartAnswer userAnswer = userAnswersByPartId.get(part.getId());
                    SectionPracticeResultResponse.PartResult result = 
                        buildSpeakingPartResult(part, userAnswer, i + 1);
                    if (result != null) {
                        partResults.add(result);
                    }
                }
            }
        }
        
        return SectionPracticeResultResponse.builder()
            .historyId(historyId)
            .section(SectionPracticeResultResponse.SectionInfo.builder()
                .sectionId(section.getId())
                .sectionName(section.getName())
                .skill(skill)
                .build())
            .startTime(history.getStartTime())
            .endTime(history.getEndTime())
            .score(history.getScore() != null ? history.getScore().doubleValue() : null)
            .overallReview(history.getReview())
            .status(history.getStatus().name())
            .parts(partResults)
            .build();
    }

    @Override
    @Transactional
    public void cancelPractice(Long historyId, Long userId) {
        VstepSectionHistory history = sectionHistoryRepository.findById(historyId)
            .orElseThrow(() -> new ResourceNotFoundException("Practice session not found"));
        
        // Verify ownership
        if (!history.getUser().getId().equals(userId)) {
            throw new IllegalStateException("You don't have permission to cancel this session");
        }
        
        // Verify session is in progress
        if (history.getStatus() != ETestStatus.IN_PROGRESS) {
            throw new IllegalStateException("Cannot cancel a session that is not in progress");
        }
        
        // Update status to cancelled
        history.setStatus(ETestStatus.CANCELLED);
        history.setEndTime(LocalDateTime.now());
        sectionHistoryRepository.save(history);
    }

    @Override
    public SectionPracticeHistoryResponse getPracticeHistory(
            Long userId, Long sectionId, int page, int size) {
        
        Pageable pageable = PageRequest.of(page, size);
        Page<VstepSectionHistory> historyPage;
        
        if (sectionId != null) {
            historyPage = sectionHistoryRepository
                .findByUserIdAndSectionIdOrderByStartTimeDesc(userId, sectionId, pageable);
        } else {
            historyPage = sectionHistoryRepository
                .findByUserIdOrderByStartTimeDesc(userId, pageable);
        }
        
        List<SectionPracticeHistoryItem> items = historyPage.stream()
            .map(this::mapToHistoryItem)
            .collect(Collectors.toList());
        
        return SectionPracticeHistoryResponse.builder()
            .items(items)
            .currentPage(page)
            .pageSize(size)
            .totalItems(historyPage.getTotalElements())
            .totalPages(historyPage.getTotalPages())
            .build();
    }

    // ========================================================================
    // Helper Methods
    // ========================================================================
    
    /**
     * Build part summaries based on section skill type.
     */
    private List<StartSectionPracticeResponse.PartSummary> buildPartSummaries(
            VstepSection section, List<Integer> partNumbers) {
        
        List<StartSectionPracticeResponse.PartSummary> summaries = new ArrayList<>();
        EVstepSkill skill = section.getSkill();
        
        switch (skill) {
            case L -> {
                List<VstepListeningPart> parts = section.getListeningParts();
                parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildListeningPartSummary(parts.get(i), partNum));
                    }
                }
            }
            case R -> {
                List<VstepReadingPart> parts = section.getReadingParts();
                parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildReadingPartSummary(parts.get(i), partNum));
                    }
                }
            }
            case W -> {
                List<VstepWritingPart> parts = section.getWritingParts();
                parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildWritingPartSummary(parts.get(i), partNum));
                    }
                }
            }
            case S -> {
                List<VstepSpeakingPart> parts = section.getSpeakingParts();
                parts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
                for (int i = 0; i < parts.size(); i++) {
                    int partNum = i + 1;
                    if (shouldIncludePart(partNum, partNumbers)) {
                        summaries.add(buildSpeakingPartSummary(parts.get(i), partNum));
                    }
                }
            }
            default -> throw new IllegalArgumentException("Unsupported skill type: " + skill);
        }
        
        return summaries;
    }
    
    /**
     * Check if a part should be included based on filter.
     */
    private boolean shouldIncludePart(int partNumber, List<Integer> partNumbers) {
        return partNumbers == null || partNumbers.isEmpty() || partNumbers.contains(partNumber);
    }
    
    /**
     * Build summary for a Listening part with questions.
     */
    private StartSectionPracticeResponse.PartSummary buildListeningPartSummary(
            VstepListeningPart part, int partNumber) {
        
        // Fetch questions for this listening part
        List<MultipleChoiceQuestion> questions = mcqRepository.findByListeningPartId(part.getId());
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .audioUrl(part.getAudioUrl())
            .questions(mapToQuestionDetails(questions))
            .build();
    }
    
    /**
     * Build summary for a Reading part with questions.
     */
    private StartSectionPracticeResponse.PartSummary buildReadingPartSummary(
            VstepReadingPart part, int partNumber) {
        
        // Fetch questions for this reading part
        List<MultipleChoiceQuestion> questions = mcqRepository.findByReadingPartId(part.getId());
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(questions.size())
            .passage(part.getPassage())
            .questions(mapToQuestionDetails(questions))
            .build();
    }
    
    /**
     * Build summary for a Writing part (no questions, just task description).
     */
    private StartSectionPracticeResponse.PartSummary buildWritingPartSummary(
            VstepWritingPart part, int partNumber) {
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(1)  // Writing tasks are typically 1 per part
            .taskDescription(part.getDescription())  // ✅ Fixed: description not taskDescription
            .build();
    }
    
    /**
     * Build summary for a Speaking part (no questions, just task description).
     */
    private StartSectionPracticeResponse.PartSummary buildSpeakingPartSummary(
            VstepSpeakingPart part, int partNumber) {
        
        return StartSectionPracticeResponse.PartSummary.builder()
            .partNumber(partNumber)
            .partId(part.getId())
            .questionCount(1)  // Speaking tasks are typically 1 per part
            .taskDescription(part.getDescription())  // ✅ Fixed: description not taskDescription
            .build();
    }
    
    /**
     * Map MCQ questions to QuestionDetail DTOs.
     * IMPORTANT: Does NOT include correctAnswer for security.
     */
    private List<StartSectionPracticeResponse.QuestionDetail> mapToQuestionDetails(
            List<MultipleChoiceQuestion> questions) {
        
        return questions.stream()
            .map(q -> StartSectionPracticeResponse.QuestionDetail.builder()
                .questionId(q.getId())
                .questionNumber(q.getQuestionNumber())
                .questionText(q.getQuestion())
                .optionA(q.getOptionA())
                .optionB(q.getOptionB())
                .optionC(q.getOptionC())
                .optionD(q.getOptionD())
                // SECURITY: NO correctAnswer field
                .build())
            .collect(Collectors.toList());
    }
    
    private SubmitSectionPracticeResponse.PartResult scoreMultipleChoicePart(
            VstepSectionHistory history, SubmitSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        Map<String, String> userAnswers = partAnswer.getMcqAnswers();
        EVstepSkill skill = history.getSection().getSkill();
        
        // Fetch questions based on part_id and skill type
        List<MultipleChoiceQuestion> questions;
        if (skill == EVstepSkill.L) {
            questions = mcqRepository.findByListeningPartId(partAnswer.getPartId());
        } else if (skill == EVstepSkill.R) {
            questions = mcqRepository.findByReadingPartId(partAnswer.getPartId());
        } else {
            throw new IllegalArgumentException("Invalid skill type for MCQ: " + skill);
        }
        
        // Build correct answers map (questionId -> correctAnswer)
        Map<String, String> correctAnswers = questions.stream()
            .collect(Collectors.toMap(
                q -> String.valueOf(q.getId()),
                q -> q.getCorrectAnswer().name()
            ));
        
        // Compare user answers with correct answers (key is questionId)
        int correctCount = 0;
        for (Map.Entry<String, String> entry : userAnswers.entrySet()) {
            String questionId = entry.getKey();
            String userAnswer = entry.getValue();
            String correctAnswer = correctAnswers.get(questionId);
            
            if (userAnswer != null && correctAnswer != null 
                && userAnswer.equalsIgnoreCase(correctAnswer)) {
                correctCount++;
            }
        }
        
        // FIXED: Calculate score based on total questions from database (not user submission count)
        int totalQuestions = questions.size();
        double score = totalQuestions > 0 
            ? BigDecimal.valueOf((correctCount * 10.0) / totalQuestions)
                .setScale(2, RoundingMode.HALF_UP).doubleValue()
            : 0.0;
        
        // Save answers with correct JSON format
        try {
            UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
                .sectionHistory(history)
                .answer(objectMapper.writeValueAsString(userAnswers))  // Save as {"questionId": "A", ...}
                .score(BigDecimal.valueOf(score).setScale(2, RoundingMode.HALF_UP))
                .type(skill)
                .partId(partAnswer.getPartId())  // Set part_id
                .build();
            
            partAnswerRepository.save(partAnswerEntity);
        } catch (JsonProcessingException e) {
            log.error("Error serializing MCQ answers for partId: {}", partAnswer.getPartId(), e);
            throw new RuntimeException("Failed to save answers", e);
        }
        
        return SubmitSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .correctCount(correctCount)
            .totalQuestions(totalQuestions)
            .score(score)
            .scored(true)
            .build();
    }
    
    /**
     * Create empty part result for MCQ parts with no submission.
     * Counts all questions as skipped (0 correct).
     */
    private SubmitSectionPracticeResponse.PartResult createEmptyMcqPartResult(
            VstepSectionHistory history,
            Long partId,
            int partNumber,
            EVstepSkill skill) {
        
        // Get total questions from exam metadata (source of truth)
        List<MultipleChoiceQuestion> allQuestions;
        if (skill == EVstepSkill.L) {
            allQuestions = mcqRepository.findByListeningPartId(partId);
        } else {
            allQuestions = mcqRepository.findByReadingPartId(partId);
        }
        int totalQuestions = allQuestions.size();
        
        // Save empty answer record
        try {
            String answerJson = objectMapper.writeValueAsString(Map.of());
            UserVstepPartAnswer answerEntity = UserVstepPartAnswer.builder()
                .sectionHistory(history)
                .answer(answerJson)
                .score(BigDecimal.ZERO)
                .type(skill)
                .partId(partId)
                .build();
            partAnswerRepository.save(answerEntity);
        } catch (JsonProcessingException e) {
            log.error("Error serializing empty answers for partId: {}", partId, e);
        }
        
        log.info("Created empty result for skipped part: partId={}, totalQuestions={}", 
            partId, totalQuestions);
        
        return SubmitSectionPracticeResponse.PartResult.builder()
            .partNumber(partNumber)
            .partId(partId)
            .correctCount(0)
            .totalQuestions(totalQuestions)
            .score(0.0)
            .scored(true)
            .build();
    }

    private SubmitSectionPracticeResponse.PartResult saveFreeTextPart(
            VstepSectionHistory history, SubmitSectionPracticeRequest.PartAnswerRequest partAnswer) {
        
        String answerText = partAnswer.getFreeTextAnswer();
        EVstepSkill skill = history.getSection().getSkill();
        
        // Save answer as plain text for later AI scoring
        UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
            .sectionHistory(history)
            .answer(answerText)  // Save as plain text
            .type(skill)
            .partId(partAnswer.getPartId())  // Set part_id
            .build();
        
        partAnswerRepository.save(partAnswerEntity);
        
        log.info("Saved free text answer for skill: {}, partId: {}, will be scored by AI later", 
            skill, partAnswer.getPartId());
        
        // Return result indicating scoring is pending
        return SubmitSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .totalQuestions(1)  // Free text is typically 1 question per part
            .scored(false)
            .build();
    }
    
    /**
     * Save free text answer WITH AI SCORE (for Writing sections).
     * Calls real AI service to assess writing quality.
     */
    private SubmitSectionPracticeResponse.PartResult saveFreeTextPartWithMockScore(
            VstepSectionHistory history, 
            SubmitSectionPracticeRequest.PartAnswerRequest partAnswer,
            EVstepSkill skill) {
        
        String answerText = partAnswer.getFreeTextAnswer();
        
        // For Writing: Use AI assessment
        if (skill == EVstepSkill.W) {
            return scoreWritingWithAi(history, partAnswer, answerText);
        }
        
        // For Speaking: Keep mock scoring for now (until speaking AI is implemented)
        return scoreWithMockAi(history, partAnswer, answerText, skill);
    }
    
    /**
     * Score writing using real AI service.
     */
    private SubmitSectionPracticeResponse.PartResult scoreWritingWithAi(
            VstepSectionHistory history,
            SubmitSectionPracticeRequest.PartAnswerRequest partAnswer,
            String answerText) {
        
        try {
            // Get writing part to retrieve topic
            VstepWritingPart writingPart = writingPartRepository.findById(partAnswer.getPartId())
                .orElseThrow(() -> new ResourceNotFoundException(
                    "Writing part not found: " + partAnswer.getPartId()));
            
            // Get topic name
            Topic topic = topicRepository.findById(writingPart.getTopicId())
                .orElseThrow(() -> new ResourceNotFoundException(
                    "Topic not found: " + writingPart.getTopicId()));
            
            String topicText = topic.getName();
            if (writingPart.getDescription() != null && !writingPart.getDescription().isEmpty()) {
                topicText = writingPart.getDescription();
            }
            
            // Build AI request - single task based on part number
            TaskRequest taskRequest = TaskRequest.builder()
                .studentResponse(answerText)
                .topic(topicText)
                .build();
            
            WritingAssessmentRequest.WritingAssessmentRequestBuilder requestBuilder = 
                WritingAssessmentRequest.builder()
                    .temperature(aiServiceProperties.getDefaultTemperature());
            
            // Determine if this is task 1 or task 2 based on part number
            // Typically: part 1 = task_1, part 2 = task_2
            if (partAnswer.getPartNumber() == 1) {
                requestBuilder.task1(taskRequest);
            } else {
                requestBuilder.task2(taskRequest);
            }
            
            WritingAssessmentRequest aiRequest = requestBuilder.build();
            
            log.info("Calling AI service for writing assessment: partId={}, partNumber={}", 
                partAnswer.getPartId(), partAnswer.getPartNumber());
            
            // Call AI service with fallback
            WritingAssessmentResponse aiResponse = aiServiceClient.callWithFallback(
                "vstep-writing", provider -> {
                    aiRequest.setProvider(provider);
                    return aiServiceClient.assessWriting(aiRequest);
                });
            
            // Get the result for the specific task
            TaskResult taskResult = partAnswer.getPartNumber() == 1 
                ? aiResponse.getTask1Result() 
                : aiResponse.getTask2Result();
            
            if (taskResult == null) {
                throw new IllegalStateException(
                    "AI service did not return result for task " + partAnswer.getPartNumber());
            }
            
            // Convert task result to JSON for review field
            String reviewJson = objectMapper.writeValueAsString(taskResult);
            
            // Save answer with AI score and review
            UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
                .sectionHistory(history)
                .answer(answerText)
                .type(EVstepSkill.W)
                .partId(partAnswer.getPartId())
                .score(BigDecimal.valueOf(taskResult.getFinalScore())
                    .setScale(2, RoundingMode.HALF_UP))
                .review(reviewJson)
                .build();
            
            partAnswerRepository.save(partAnswerEntity);
            
            log.info("AI assessment completed: partId={}, score={}, bandLevel={}", 
                partAnswer.getPartId(), taskResult.getFinalScore(), taskResult.getBandLevel());
            
            // Return result with full AI assessment details
            return SubmitSectionPracticeResponse.PartResult.builder()
                .partNumber(partAnswer.getPartNumber())
                .partId(partAnswer.getPartId())
                .score(taskResult.getFinalScore())
                .totalQuestions(1)
                .scored(true)
                // AI Writing Assessment Details
                .build();
                
        } catch (AiServiceClient.AiServiceException e) {
            log.error("AI service error for writing assessment", e);
            // Fall back to saving without score
            return saveWithoutScore(history, partAnswer, answerText, EVstepSkill.W, 
                "AI service temporarily unavailable: " + e.getMessage());
            
        } catch (JsonProcessingException e) {
            log.error("Error serializing AI response", e);
            return saveWithoutScore(history, partAnswer, answerText, EVstepSkill.W, 
                "Error processing AI response");
            
        } catch (Exception e) {
            log.error("Unexpected error during AI writing assessment", e);
            return saveWithoutScore(history, partAnswer, answerText, EVstepSkill.W, 
                "Unexpected error during assessment");
        }
    }
    
    /**
     * Mock scoring for Speaking (until speaking AI is implemented).
     */
    private SubmitSectionPracticeResponse.PartResult scoreWithMockAi(
            VstepSectionHistory history,
            SubmitSectionPracticeRequest.PartAnswerRequest partAnswer,
            String answerText,
            EVstepSkill skill) {
        
        // MOCK AI SCORING - Generate random score between 5.0 and 9.0
        double mockScore = 5.0 + (Math.random() * 4.0);
        mockScore = Math.round(mockScore * 10.0) / 10.0;
        
        String mockFeedback = "Mock feedback for speaking. "
            + "Real AI assessment coming soon.";
        
        UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
            .sectionHistory(history)
            .answer(answerText)
            .type(skill)
            .partId(partAnswer.getPartId())
            .score(BigDecimal.valueOf(mockScore).setScale(2, RoundingMode.HALF_UP))
            .review(mockFeedback)
            .build();
        
        partAnswerRepository.save(partAnswerEntity);
        
        log.info("MOCK AI SCORING: skill={}, partId={}, score={}", 
            skill, partAnswer.getPartId(), mockScore);
        
        return SubmitSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .score(mockScore)
            .totalQuestions(1)
            .scored(true)
            .build();
    }
    
    /**
     * Save answer without score (fallback for errors).
     */
    private SubmitSectionPracticeResponse.PartResult saveWithoutScore(
            VstepSectionHistory history,
            SubmitSectionPracticeRequest.PartAnswerRequest partAnswer,
            String answerText,
            EVstepSkill skill,
            String errorMessage) {
        
        UserVstepPartAnswer partAnswerEntity = UserVstepPartAnswer.builder()
            .sectionHistory(history)
            .answer(answerText)
            .type(skill)
            .partId(partAnswer.getPartId())
            .review("Error: " + errorMessage)
            .build();
        
        partAnswerRepository.save(partAnswerEntity);
        
        log.warn("Saved answer without score: partId={}, error={}", 
            partAnswer.getPartId(), errorMessage);
        
        return SubmitSectionPracticeResponse.PartResult.builder()
            .partNumber(partAnswer.getPartNumber())
            .partId(partAnswer.getPartId())
            .totalQuestions(1)
            .scored(false)
            .build();
    }
    
    /**
     * Convert AI service ScoreDetail map to response ScoreDetail map.
     */
    private Map<String, SubmitSectionPracticeResponse.ScoreDetail> convertToScoreDetailMap(
            Map<String, TaskResult.ScoreDetail> aiScores) {
        
        if (aiScores == null) {
            return null;
        }
        
        Map<String, SubmitSectionPracticeResponse.ScoreDetail> result = new HashMap<>();
        
        aiScores.forEach((key, value) -> {
            if (value != null) {
                result.put(key, SubmitSectionPracticeResponse.ScoreDetail.builder()
                    .score(value.getScore())
                    .comment(value.getComment())
                    .build());
            }
        });
        
        return result;
    }
    
    private SectionPracticeHistoryItem mapToHistoryItem(VstepSectionHistory history) {
        Long durationSeconds = null;
        if (history.getStartTime() != null && history.getEndTime() != null) {
            durationSeconds = Duration.between(
                history.getStartTime(), history.getEndTime()
            ).getSeconds();
        }
        
        Double score = history.getScore() != null 
            ? history.getScore().doubleValue() : null;
        
        return SectionPracticeHistoryItem.builder()
            .historyId(history.getId())
            .sectionId(history.getSection().getId())
            .sectionName(history.getSection().getName())
            .skill(history.getSection().getSkill())
            .startTime(history.getStartTime())
            .submitTime(history.getEndTime())
            .durationSeconds(durationSeconds)
            .status(history.getStatus().name())
            .score(score)
            .build();
    }
    
    /**
     * Build question results with original questions, correct answers, and user answers.
     * FIXED: Now builds results for ALL questions, including unanswered ones.
     */
    private SectionPracticeResultResponse.PartResult buildListeningPartResult(
            VstepListeningPart part, 
            UserVstepPartAnswer userAnswer, 
            int partNumber,
            VstepSection section) {
        
        // Get all questions for this part from metadata
        List<MultipleChoiceQuestion> allQuestions = mcqRepository.findByListeningPartId(part.getId());
        
        // Parse user answers if available
        Map<String, String> userAnswersMap = parseUserMcqAnswers(userAnswer);
        
        // Build question results for ALL questions
        List<SectionPracticeResultResponse.QuestionResult> questionResults = 
            buildAllQuestionResults(allQuestions, userAnswersMap);
        
        // Fetch transcripts
        List<SectionPracticeResultResponse.TranscriptDetail> transcripts = new ArrayList<>();
        List<Long> transcriptIds = new ArrayList<>();
        
        if (part.getParagraph1() != null) transcriptIds.add(part.getParagraph1());
        if (part.getParagraph2() != null) transcriptIds.add(part.getParagraph2());
        if (part.getParagraph3() != null) transcriptIds.add(part.getParagraph3());
        
        if (!transcriptIds.isEmpty()) {
            List<com.us.aivstep.entity.VstepListeningPartTranscript> transcriptEntities = 
                transcriptRepository.findAllById(transcriptIds);
            
            // Map by ID to preserve order
            Map<Long, com.us.aivstep.entity.VstepListeningPartTranscript> transcriptMap = 
                transcriptEntities.stream()
                    .collect(Collectors.toMap(
                        com.us.aivstep.entity.VstepListeningPartTranscript::getId, 
                        t -> t
                    ));
            
            // Add in order of paragraphs
            for (Long id : transcriptIds) {
                com.us.aivstep.entity.VstepListeningPartTranscript t = transcriptMap.get(id);
                if (t != null) {
                    transcripts.add(SectionPracticeResultResponse.TranscriptDetail.builder()
                        .topic(t.getTopic())
                        .transcript(t.getTranscript())
                        .build());
                }
            }
        }

        return SectionPracticeResultResponse.PartResult.builder()
            .partId(part.getId())
            .partNumber(partNumber)
            .score(userAnswer != null && userAnswer.getScore() != null 
                ? userAnswer.getScore().doubleValue() : 0.0)
            .review(userAnswer != null ? userAnswer.getReview() : null)
            .type(EVstepSkill.L)
            .audioUrl(part.getAudioUrl())
            .transcripts(transcripts)
            .questions(questionResults)
            .build();
    }
    
    /**
     * Build result for Reading part including ALL questions.
     */
    private SectionPracticeResultResponse.PartResult buildReadingPartResult(
            VstepReadingPart part, 
            UserVstepPartAnswer userAnswer, 
            int partNumber,
            VstepSection section) {
        
        // Get all questions for this part from metadata
        List<MultipleChoiceQuestion> allQuestions = mcqRepository.findByReadingPartId(part.getId());
        
        // Parse user answers if available
        Map<String, String> userAnswersMap = parseUserMcqAnswers(userAnswer);
        
        // Build question results for ALL questions
        List<SectionPracticeResultResponse.QuestionResult> questionResults = 
            buildAllQuestionResults(allQuestions, userAnswersMap);
        
        return SectionPracticeResultResponse.PartResult.builder()
            .partId(part.getId())
            .partNumber(partNumber)
            .score(userAnswer != null && userAnswer.getScore() != null 
                ? userAnswer.getScore().doubleValue() : 0.0)
            .review(userAnswer != null ? userAnswer.getReview() : null)
            .type(EVstepSkill.R)
            .passage(part.getPassage())
            .questions(questionResults)
            .build();
    }
    
    /**
     * Build result for Writing part.
     */
    private SectionPracticeResultResponse.PartResult buildWritingPartResult(
            VstepWritingPart part, 
            UserVstepPartAnswer userAnswer, 
            int partNumber) {
        
        List<SectionPracticeResultResponse.QuestionResult> questionResults = new ArrayList<>();
        
        // Writing has 1 task per part
        questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
            .questionId(part.getId())
            .questionText(part.getDescription())
            .questionType("free_text")
            .userAnswer(userAnswer != null ? userAnswer.getAnswer() : null)
            .score(userAnswer != null && userAnswer.getScore() != null 
                ? userAnswer.getScore().doubleValue() : null)
            .build());
        
        return SectionPracticeResultResponse.PartResult.builder()
            .partId(part.getId())
            .partNumber(partNumber)
            .score(userAnswer != null && userAnswer.getScore() != null 
                ? userAnswer.getScore().doubleValue() : null)
            .review(userAnswer != null ? userAnswer.getReview() : null)
            .type(EVstepSkill.W)
            .questions(questionResults)
            .build();
    }
    
    /**
     * Build result for Speaking part.
     */
    private SectionPracticeResultResponse.PartResult buildSpeakingPartResult(
            VstepSpeakingPart part, 
            UserVstepPartAnswer userAnswer, 
            int partNumber) {
        
        List<SectionPracticeResultResponse.QuestionResult> questionResults = new ArrayList<>();
        
        // Speaking has 1 task per part
        questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
            .questionId(part.getId())
            .questionText(part.getDescription())
            .questionType("free_text")
            .userAnswer(userAnswer != null ? userAnswer.getAnswer() : null)
            .score(userAnswer != null && userAnswer.getScore() != null 
                ? userAnswer.getScore().doubleValue() : null)
            .build());
        
        return SectionPracticeResultResponse.PartResult.builder()
            .partId(part.getId())
            .partNumber(partNumber)
            .score(userAnswer != null && userAnswer.getScore() != null 
                ? userAnswer.getScore().doubleValue() : null)
            .review(userAnswer != null ? userAnswer.getReview() : null)
            .type(EVstepSkill.S)
            .questions(questionResults)
            .build();
    }
    
    /**
     * Parse user MCQ answers from JSON.
     */
    private Map<String, String> parseUserMcqAnswers(UserVstepPartAnswer userAnswer) {
        if (userAnswer == null || userAnswer.getAnswer() == null 
                || userAnswer.getAnswer().trim().isEmpty()) {
            return Map.of();
        }
        
        try {
            return objectMapper.readValue(userAnswer.getAnswer(), 
                new com.fasterxml.jackson.core.type.TypeReference<Map<String, String>>() {});
        } catch (JsonProcessingException e) {
            log.warn("Failed to parse user MCQ answers: {}", userAnswer.getAnswer());
            return Map.of();
        }
    }
    
    /**
     * Build question results for ALL questions, including unanswered ones.
     */
    private List<SectionPracticeResultResponse.QuestionResult> buildAllQuestionResults(
            List<MultipleChoiceQuestion> allQuestions,
            Map<String, String> userAnswersMap) {
        
        List<SectionPracticeResultResponse.QuestionResult> results = new ArrayList<>();
        
        for (MultipleChoiceQuestion question : allQuestions) {
            String userAnswer = userAnswersMap.get(String.valueOf(question.getId()));
            boolean isCorrect = false;
            
            if (userAnswer != null && question.getCorrectAnswer() != null) {
                isCorrect = question.getCorrectAnswer().name().equalsIgnoreCase(userAnswer);
            }
            
            results.add(SectionPracticeResultResponse.QuestionResult.builder()
                .questionId(question.getId())
                .questionText(question.getQuestion())
                .questionType("multiple_choice")
                .optionA(question.getOptionA())
                .optionB(question.getOptionB())
                .optionC(question.getOptionC())
                .optionD(question.getOptionD())
                .correctAnswer(question.getCorrectAnswer() != null 
                    ? question.getCorrectAnswer().name() : null)
                .userAnswer(userAnswer)  // null if user didn't answer
                .isCorrect(isCorrect)
                .explanation(question.getExplanation())
                .build());
        }
        
        return results;
    }
    
    /**
     * Build question results with original questions, correct answers, and user answers.
     * @deprecated Use buildAllQuestionResults instead for new code paths.
     */
    private List<SectionPracticeResultResponse.QuestionResult> buildQuestionResults(
            VstepSection section, UserVstepPartAnswer userAnswer, EVstepSkill skill) {
        
        List<SectionPracticeResultResponse.QuestionResult> questionResults = new ArrayList<>();
        
        try {
            // Parse user's submitted answers
            String answerJson = userAnswer.getAnswer();
            
            if (answerJson == null || answerJson.trim().isEmpty()) {
                log.warn("Answer JSON is empty for user answer ID: {}", userAnswer.getId());
                return questionResults;
            }
            
            // For multiple choice questions (Listening/Reading)
            if (skill == EVstepSkill.L || skill == EVstepSkill.R) {
                try {
                    // Parse as JSON object {"1": "A", "2": "B", ...}
                    Map<String, String> answersMap = objectMapper.readValue(answerJson, 
                        new com.fasterxml.jackson.core.type.TypeReference<Map<String, String>>() {});
                    
                    // Get all questions for this section and group by part
                    Map<Long, List<MultipleChoiceQuestion>> questionsByPart = new HashMap<>();
                    Map<Long, String> partAudioUrls = new HashMap<>(); // For listening
                    Map<Long, String> partPassages = new HashMap<>(); // For reading
                    
                    if (skill == EVstepSkill.L) {
                        // Get all listening parts for this section
                        section.getListeningParts().forEach(part -> {
                            List<MultipleChoiceQuestion> questions = 
                                mcqRepository.findByListeningPartId(part.getId());
                            questions.forEach(q -> {
                                questionsByPart
                                    .computeIfAbsent(part.getId(), k -> new ArrayList<>())
                                    .add(q);
                            });
                            partAudioUrls.put(part.getId(), part.getAudioUrl());
                        });
                    } else {
                        // Get all reading parts for this section
                        section.getReadingParts().forEach(part -> {
                            List<MultipleChoiceQuestion> questions = 
                                mcqRepository.findByReadingPartId(part.getId());
                            questions.forEach(q -> {
                                questionsByPart
                                    .computeIfAbsent(part.getId(), k -> new ArrayList<>())
                                    .add(q);
                            });
                            partPassages.put(part.getId(), part.getPassage());
                        });
                    }
                    
                    // Flatten all questions and create a map by question ID
                    Map<Long, MultipleChoiceQuestion> questionsMap = new HashMap<>();
                    
                    for (Map.Entry<Long, List<MultipleChoiceQuestion>> entry : questionsByPart.entrySet()) {
                        for (MultipleChoiceQuestion q : entry.getValue()) {
                            questionsMap.put(q.getId(), q);
                        }
                    }
                    
                    // Build results for each user answer (key is now questionId)
                    for (Map.Entry<String, String> entry : answersMap.entrySet()) {
                        Long questionId = Long.parseLong(entry.getKey());
                        String userAns = entry.getValue();
                        
                        MultipleChoiceQuestion question = questionsMap.get(questionId);
                        
                        if (question != null) {
                            boolean isCorrect = question.getCorrectAnswer() != null 
                                && question.getCorrectAnswer().name().equals(userAns);
                            
                            questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
                                .questionId(questionId)
                                .questionText(question.getQuestion())
                                .questionType("multiple_choice")
                                .optionA(question.getOptionA())
                                .optionB(question.getOptionB())
                                .optionC(question.getOptionC())
                                .optionD(question.getOptionD())
                                .correctAnswer(question.getCorrectAnswer() != null 
                                    ? question.getCorrectAnswer().name() : null)
                                .userAnswer(userAns)
                                .isCorrect(isCorrect)
                                .explanation(question.getExplanation())
                                .build());
                        } else {
                            // Question not found in database, use placeholder
                            log.warn("Question with ID {} not found in database for section {}", 
                                questionId, section.getId());
                            questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
                                .questionId(questionId)
                                .questionText("Question " + questionId)
                                .questionType("multiple_choice")
                                .userAnswer(userAns)
                                .build());
                        }
                    }
                } catch (JsonProcessingException e) {
                    log.error("Failed to parse L/R answer as JSON: {}", answerJson, e);
                }
            } else {
                // For free text questions (Writing/Speaking)
                // Answer is stored as plain text, not JSON
                questionResults.add(SectionPracticeResultResponse.QuestionResult.builder()
                    .questionId(1L)
                    .questionText("Response") 
                    .questionType("free_text")
                    .userAnswer(answerJson)
                    .score(userAnswer.getScore() != null ? userAnswer.getScore().doubleValue() : null)
                    .build());
            }
            
        } catch (Exception e) {
            log.error("Error building question results for answer ID {}", userAnswer.getId(), e);
        }
        
        return questionResults;
    }
}
