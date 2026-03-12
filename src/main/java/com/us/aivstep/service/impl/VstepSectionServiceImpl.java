package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.vstep.AssembleVstepTestRequest;
import com.us.aivstep.dto.vstep.CreateListeningSectionRequest;
import com.us.aivstep.dto.vstep.CreateReadingSectionRequest;
import com.us.aivstep.dto.vstep.CreateSpeakingSectionRequest;
import com.us.aivstep.dto.vstep.CreateWritingSectionRequest;
import com.us.aivstep.dto.vstep.CreateVstepSectionResponse;
import com.us.aivstep.dto.vstep.MultipleChoiceQuestionDetailResponse;
import com.us.aivstep.dto.vstep.UpdateListeningSectionRequest;
import com.us.aivstep.dto.vstep.UpdateReadingSectionRequest;
import com.us.aivstep.dto.vstep.UpdateSpeakingSectionRequest;
import com.us.aivstep.dto.vstep.UpdateWritingSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.admin.AdminListeningSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminReadingSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminSpeakingSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminWritingSectionResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.dto.vstep.VstepSectionOverviewResponse;
import com.us.aivstep.entity.MultipleChoiceQuestion;
import com.us.aivstep.entity.Test;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.entity.VstepListeningPart;
import com.us.aivstep.entity.VstepReadingPart;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepSpeakingPart;
import com.us.aivstep.entity.VstepWritingPart;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.enums.vstep.EMcqType;
import com.us.aivstep.enums.vstep.ETestLabel;
import com.us.aivstep.repository.MultipleChoiceQuestionRepository;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.repository.VstepListeningPartRepository;
import com.us.aivstep.repository.VstepListeningPartTranscriptRepository;
import com.us.aivstep.repository.VstepReadingPartRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepSpeakingPartRepository;
import com.us.aivstep.repository.VstepWritingPartRepository;
import com.us.aivstep.entity.VstepListeningPartTranscript;
import com.us.aivstep.enums.forum.TopicType;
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
    private final MultipleChoiceQuestionRepository multipleChoiceQuestionRepository;
    private final TopicRepository topicRepository;
    
    @Override
    @Transactional(readOnly = true)
    public AdminListeningSectionResponse getListeningSectionAdmin(Long id) {
        log.info("Getting Listening section for Admin by ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        if (section.getSkill() != EVstepSkill.L) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Listening section");
        }
        
        List<VstepListeningPart> listeningParts = listeningPartRepository.findBySectionId(section.getId());
        listeningParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        // Build transcript map
        List<Long> paragraphIds = new ArrayList<>();
        for (VstepListeningPart part : listeningParts) {
            if (part.getParagraph1() != null) paragraphIds.add(part.getParagraph1());
            if (part.getParagraph2() != null) paragraphIds.add(part.getParagraph2());
            if (part.getParagraph3() != null) paragraphIds.add(part.getParagraph3());
        }
        
        Map<Long, com.us.aivstep.entity.VstepListeningPartTranscript> transcriptMap = new HashMap<>();
        if (!paragraphIds.isEmpty()) {
            transcriptRepository.findAllByIdIn(paragraphIds).forEach(
                t -> transcriptMap.put(t.getId(), t)
            );
        }
        
        int totalQuestions = 0;
        List<AdminListeningSectionResponse.AdminListeningPartResponse> parts = new ArrayList<>();
        
        for (VstepListeningPart part : listeningParts) {
            List<AdminListeningSectionResponse.TranscriptDetail> transcripts = new ArrayList<>();
            if (part.getParagraph1() != null && transcriptMap.containsKey(part.getParagraph1())) {
                var t = transcriptMap.get(part.getParagraph1());
                transcripts.add(new AdminListeningSectionResponse.TranscriptDetail(t.getId(), t.getTopic(), t.getTranscript()));
            }
            if (part.getParagraph2() != null && transcriptMap.containsKey(part.getParagraph2())) {
                var t = transcriptMap.get(part.getParagraph2());
                transcripts.add(new AdminListeningSectionResponse.TranscriptDetail(t.getId(), t.getTopic(), t.getTranscript()));
            }
            if (part.getParagraph3() != null && transcriptMap.containsKey(part.getParagraph3())) {
                var t = transcriptMap.get(part.getParagraph3());
                transcripts.add(new AdminListeningSectionResponse.TranscriptDetail(t.getId(), t.getTopic(), t.getTranscript()));
            }
            
            List<MultipleChoiceQuestionDetailResponse> questions = part.getQuestions() != null 
                    ? part.getQuestions().stream().map(MultipleChoiceQuestionDetailResponse::fromEntity).toList()
                    : new ArrayList<>();
            
            totalQuestions += questions.size();
            
            parts.add(AdminListeningSectionResponse.AdminListeningPartResponse.builder()
                    .id(part.getId())
                    .partNumber(part.getPartNumber())
                    .audioUrl(part.getAudioUrl())
                    .transcripts(transcripts)
                    .questionCount(questions.size())
                    .questions(questions)
                    .build());
        }
        
        return AdminListeningSectionResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .totalParts(parts.size())
                .totalQuestions(totalQuestions)
                .parts(parts)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public AdminReadingSectionResponse getReadingSectionAdmin(Long id) {
        log.info("Getting Reading section for Admin by ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        if (section.getSkill() != EVstepSkill.R) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Reading section");
        }
        
        List<VstepReadingPart> readingParts = readingPartRepository.findBySectionId(section.getId());
        readingParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        int totalQuestions = 0;
        List<AdminReadingSectionResponse.AdminReadingPartResponse> parts = new ArrayList<>();
        
        for (VstepReadingPart part : readingParts) {
            List<MultipleChoiceQuestionDetailResponse> questions = part.getQuestions() != null 
                    ? part.getQuestions().stream().map(MultipleChoiceQuestionDetailResponse::fromEntity).toList()
                    : new ArrayList<>();
                    
            totalQuestions += questions.size();
            
            parts.add(AdminReadingSectionResponse.AdminReadingPartResponse.builder()
                    .id(part.getId())
                    .partNumber(part.getPartNumber())
                    .topic(part.getTopic())
                    .passage(part.getPassage())
                    .questionCount(questions.size())
                    .questions(questions)
                    .build());
        }
        
        return AdminReadingSectionResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .totalParts(parts.size())
                .totalQuestions(totalQuestions)
                .parts(parts)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public AdminWritingSectionResponse getWritingSectionAdmin(Long id) {
        log.info("Getting Writing section for Admin by ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        if (section.getSkill() != EVstepSkill.W) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Writing section");
        }
        
        List<VstepWritingPart> writingParts = writingPartRepository.findBySectionId(section.getId());
        writingParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        List<Long> topicIds = writingParts.stream()
                .map(VstepWritingPart::getTopicId)
                .filter(java.util.Objects::nonNull)
                .distinct()
                .toList();
                
        Map<Long, String> topicMap = new HashMap<>();
        if (!topicIds.isEmpty()) {
            topicRepository.findAllById(topicIds).forEach(
                topic -> topicMap.put(topic.getId(), topic.getName())
            );
        }
        
        List<AdminWritingSectionResponse.AdminWritingPartResponse> parts = new ArrayList<>();
        
        for (VstepWritingPart part : writingParts) {
            parts.add(AdminWritingSectionResponse.AdminWritingPartResponse.builder()
                    .id(part.getId())
                    .partNumber(part.getPartNumber())
                    .topic(part.getTopicId() != null ? topicMap.get(part.getTopicId()) : null)
                    .description(part.getDescription())
                    .sample(part.getSample())
                    .build());
        }
        
        return AdminWritingSectionResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .totalParts(parts.size())
                .parts(parts)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public AdminSpeakingSectionResponse getSpeakingSectionAdmin(Long id) {
        log.info("Getting Speaking section for Admin by ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        if (section.getSkill() != EVstepSkill.S) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Speaking section");
        }
        
        List<VstepSpeakingPart> speakingParts = speakingPartRepository.findBySectionId(section.getId());
        speakingParts.sort(java.util.Comparator.comparing(p -> Integer.parseInt(p.getPartNumber())));
        
        List<Long> topicIds = speakingParts.stream()
                .map(VstepSpeakingPart::getTopicId)
                .filter(java.util.Objects::nonNull)
                .distinct()
                .toList();
                
        Map<Long, String> topicMap = new HashMap<>();
        if (!topicIds.isEmpty()) {
            topicRepository.findAllById(topicIds).forEach(
                topic -> topicMap.put(topic.getId(), topic.getName())
            );
        }
        
        List<AdminSpeakingSectionResponse.AdminSpeakingPartResponse> parts = new ArrayList<>();
        
        for (VstepSpeakingPart part : speakingParts) {
            parts.add(AdminSpeakingSectionResponse.AdminSpeakingPartResponse.builder()
                    .id(part.getId())
                    .partNumber(part.getPartNumber())
                    .topic(part.getTopicId() != null ? topicMap.get(part.getTopicId()) : null)
                    .name(part.getName())
                    .description(part.getDescription())
                    .audioSampleUrl(part.getAudioSampleUrl())
                    .transcriptSample(part.getTranscriptSample())
                    .build());
        }
        
        return AdminSpeakingSectionResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .totalParts(parts.size())
                .parts(parts)
                .build();
    }
    
    @Override
    @Transactional
    public CreateVstepSectionResponse createListeningSection(
            CreateListeningSectionRequest request, List<org.springframework.web.multipart.MultipartFile> audioFiles) {
        log.info("Creating VSTEP Listening section with {} parts", request.getParts().size());
        
        // Validate: number of audio files should match number of parts
        if (audioFiles == null || audioFiles.size() != request.getParts().size()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, 
                    "Number of audio files (" + (audioFiles != null ? audioFiles.size() : 0) 
                    + ") must match number of parts (" + request.getParts().size() + ")");
        }
        
        // 1. Create VstepSection with skill = L
        VstepSection.VstepSectionBuilder sectionBuilder = VstepSection.builder()
                .skill(EVstepSkill.L)
                .durationMinutes(request.getDurationMinutes())
                .name(request.getName());
        
        // Attach to test if testId is provided
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.L, null);
        if (test != null) {
            sectionBuilder.test(test);
        }
        
        VstepSection section = sectionBuilder.build();
        VstepSection savedSection = vstepSectionRepository.save(section);
        log.info("Created Listening section with ID: {}", savedSection.getId());
        
        int totalQuestions = 0;
        
        // 2. Process each part
        List<CreateListeningSectionRequest.ListeningPartRequest> partRequests = request.getParts();
        for (int i = 0; i < partRequests.size(); i++) {
            CreateListeningSectionRequest.ListeningPartRequest partRequest = partRequests.get(i);
            org.springframework.web.multipart.MultipartFile audioFile = audioFiles.get(i);
            
            // 2a. Save audio file to disk
            String audioUrl = saveAudioFile(audioFile, savedSection.getId(), partRequest.getPartNumber());
            
            // 2b. Save transcript paragraphs and collect their IDs
            Long paragraph1Id = null;
            Long paragraph2Id = null;
            Long paragraph3Id = null;
            
            if (partRequest.getTranscripts() != null && !partRequest.getTranscripts().isEmpty()) {
                List<CreateListeningSectionRequest.TranscriptRequest> transcripts = partRequest.getTranscripts();
                
                if (transcripts.size() > 3) {
                    throw new ResponseStatusException(HttpStatus.BAD_REQUEST, 
                            "Each part can have at most 3 transcript paragraphs");
                }
                
                if (transcripts.size() >= 1) {
                    VstepListeningPartTranscript t1 = VstepListeningPartTranscript.builder()
                            .topic(transcripts.get(0).getTopic())
                            .transcript(transcripts.get(0).getTranscript())
                            .build();
                    paragraph1Id = transcriptRepository.save(t1).getId();
                }
                if (transcripts.size() >= 2) {
                    VstepListeningPartTranscript t2 = VstepListeningPartTranscript.builder()
                            .topic(transcripts.get(1).getTopic())
                            .transcript(transcripts.get(1).getTranscript())
                            .build();
                    paragraph2Id = transcriptRepository.save(t2).getId();
                }
                if (transcripts.size() >= 3) {
                    VstepListeningPartTranscript t3 = VstepListeningPartTranscript.builder()
                            .topic(transcripts.get(2).getTopic())
                            .transcript(transcripts.get(2).getTranscript())
                            .build();
                    paragraph3Id = transcriptRepository.save(t3).getId();
                }
            }
            
            // 2c. Create VstepListeningPart
            VstepListeningPart listeningPart = VstepListeningPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .audioUrl(audioUrl)
                    .paragraph1(paragraph1Id)
                    .paragraph2(paragraph2Id)
                    .paragraph3(paragraph3Id)
                    .section(savedSection)
                    .build();
            
            VstepListeningPart savedPart = listeningPartRepository.save(listeningPart);
            log.info("Created Listening part {} with ID: {}", partRequest.getPartNumber(), savedPart.getId());
            
            // 2d. Create MultipleChoiceQuestions
            if (partRequest.getQuestions() != null && !partRequest.getQuestions().isEmpty()) {
                List<MultipleChoiceQuestion> questions = new ArrayList<>();
                
                for (CreateListeningSectionRequest.QuestionRequest qRequest : partRequest.getQuestions()) {
                    MultipleChoiceQuestion question = MultipleChoiceQuestion.builder()
                            .question(qRequest.getQuestion())
                            .optionA(qRequest.getOptionA())
                            .optionB(qRequest.getOptionB())
                            .optionC(qRequest.getOptionC())
                            .optionD(qRequest.getOptionD())
                            .correctAnswer(qRequest.getCorrectAnswer())
                            .explanation(qRequest.getExplanation())
                            .questionNumber(qRequest.getQuestionNumber())
                            .type(EMcqType.L)
                            .partId(savedPart.getId())
                            .build();
                    questions.add(question);
                }
                
                multipleChoiceQuestionRepository.saveAll(questions);
                totalQuestions += questions.size();
                log.info("Created {} questions for part {}", questions.size(), partRequest.getPartNumber());
            }
        }
        
        log.info("Listening section created successfully - ID: {}, parts: {}, questions: {}", 
                savedSection.getId(), request.getParts().size(), totalQuestions);
        
        // Build response
        VstepSectionDetailResponse sectionDetail = VstepSectionDetailResponse.builder()
                .id(savedSection.getId())
                .skill(savedSection.getSkill())
                .durationMinutes(savedSection.getDurationMinutes())
                .name(savedSection.getName())
                .testId(savedSection.getTest() != null ? savedSection.getTest().getId() : null)
                .testName(savedSection.getTest() != null ? savedSection.getTest().getName() : null)
                .isStandalone(savedSection.getTest() == null)
                .totalParts(request.getParts().size())
                .totalQuestions(totalQuestions)
                .build();
        
        return CreateVstepSectionResponse.builder()
                .message(Message.LISTENING_SECTION_CREATE_SUCCESS)
                .section(sectionDetail)
                .build();
    }
    
    /**
     * Save an audio file to disk.
     * Path format: uploads/audios/vstep_tests/section{sectionId}/p{partNumber}.mp3
     *
     * @param audioFile the audio file to save
     * @param sectionId the section ID
     * @param partNumber the part number
     * @return the relative path to the saved file
     */
    private String saveAudioFile(org.springframework.web.multipart.MultipartFile audioFile, Long sectionId, String partNumber) {
        try {
            String dirPath = "uploads/audios/vstep_tests/section" + sectionId;
            java.nio.file.Path directory = java.nio.file.Paths.get(System.getProperty("user.dir"), dirPath);
            java.nio.file.Files.createDirectories(directory);
            
            // Get file extension from original filename, default to .mp3
            String originalFilename = audioFile.getOriginalFilename();
            String extension = ".mp3";
            if (originalFilename != null && originalFilename.contains(".")) {
                extension = originalFilename.substring(originalFilename.lastIndexOf("."));
            }
            
            String fileName = "p" + partNumber + extension;
            java.nio.file.Path filePath = directory.resolve(fileName);
            audioFile.transferTo(filePath.toFile());
            
            String savedPath = dirPath + "/" + fileName;
            log.info("Saved audio file to: {}", savedPath);
            return savedPath;
        } catch (java.io.IOException e) {
            log.error("Failed to save audio file for section {} part {}", sectionId, partNumber, e);
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to save audio file: " + e.getMessage());
        }
    }
    
    @Override
    @Transactional
    public CreateVstepSectionResponse createReadingSection(CreateReadingSectionRequest request) {
        log.info("Creating VSTEP Reading section with {} parts", request.getParts().size());
        
        // 1. Create VstepSection with skill = R
        VstepSection.VstepSectionBuilder sectionBuilder = VstepSection.builder()
                .skill(EVstepSkill.R)
                .durationMinutes(request.getDurationMinutes())
                .name(request.getName());
        
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.R, null);
        if (test != null) {
            sectionBuilder.test(test);
        }
        
        VstepSection section = sectionBuilder.build();
        VstepSection savedSection = vstepSectionRepository.save(section);
        log.info("Created Reading section with ID: {}", savedSection.getId());
        
        int totalQuestions = 0;
        
        // 2. Process each part
        for (CreateReadingSectionRequest.ReadingPartRequest partRequest : request.getParts()) {
            
            // 2a. Create VstepReadingPart
            VstepReadingPart readingPart = VstepReadingPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .topic(partRequest.getTopic())
                    .passage(partRequest.getPassage())
                    .section(savedSection)
                    .build();
            
            VstepReadingPart savedPart = readingPartRepository.save(readingPart);
            log.info("Created Reading part {} with ID: {}", partRequest.getPartNumber(), savedPart.getId());
            
            // 2b. Create MultipleChoiceQuestions
            if (partRequest.getQuestions() != null && !partRequest.getQuestions().isEmpty()) {
                List<MultipleChoiceQuestion> questions = new ArrayList<>();
                
                for (CreateReadingSectionRequest.QuestionRequest qRequest : partRequest.getQuestions()) {
                    MultipleChoiceQuestion question = MultipleChoiceQuestion.builder()
                            .question(qRequest.getQuestion())
                            .optionA(qRequest.getOptionA())
                            .optionB(qRequest.getOptionB())
                            .optionC(qRequest.getOptionC())
                            .optionD(qRequest.getOptionD())
                            .correctAnswer(qRequest.getCorrectAnswer())
                            .explanation(qRequest.getExplanation())
                            .questionNumber(qRequest.getQuestionNumber())
                            .type(EMcqType.R)
                            .partId(savedPart.getId())
                            .build();
                    questions.add(question);
                }
                
                multipleChoiceQuestionRepository.saveAll(questions);
                totalQuestions += questions.size();
                log.info("Created {} questions for part {}", questions.size(), partRequest.getPartNumber());
            }
        }
        
        log.info("Reading section created successfully - ID: {}, parts: {}, questions: {}",
                savedSection.getId(), request.getParts().size(), totalQuestions);
        
        VstepSectionDetailResponse sectionDetail = VstepSectionDetailResponse.builder()
                .id(savedSection.getId())
                .skill(savedSection.getSkill())
                .durationMinutes(savedSection.getDurationMinutes())
                .name(savedSection.getName())
                .testId(savedSection.getTest() != null ? savedSection.getTest().getId() : null)
                .testName(savedSection.getTest() != null ? savedSection.getTest().getName() : null)
                .isStandalone(savedSection.getTest() == null)
                .totalParts(request.getParts().size())
                .totalQuestions(totalQuestions)
                .build();
        
        return CreateVstepSectionResponse.builder()
                .message(Message.READING_SECTION_CREATE_SUCCESS)
                .section(sectionDetail)
                .build();
    }
    
    @Override
    @Transactional
    public CreateVstepSectionResponse createWritingSection(CreateWritingSectionRequest request) {
        log.info("Creating VSTEP Writing section with {} parts", request.getParts().size());
        
        // 1. Create VstepSection with skill = W
        VstepSection.VstepSectionBuilder sectionBuilder = VstepSection.builder()
                .skill(EVstepSkill.W)
                .durationMinutes(request.getDurationMinutes())
                .name(request.getName());
        
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.W, null);
        if (test != null) {
            sectionBuilder.test(test);
        }
        
        VstepSection section = sectionBuilder.build();
        VstepSection savedSection = vstepSectionRepository.save(section);
        log.info("Created Writing section with ID: {}", savedSection.getId());
        
        // 2. Process each part
        for (CreateWritingSectionRequest.WritingPartRequest partRequest : request.getParts()) {
            
            // 2a. Create or find Topic
            Topic savedTopic = topicRepository.findByNameAndType(partRequest.getTopicName(), TopicType.QUESTION)
                    .orElseGet(() -> topicRepository.save(Topic.builder()
                            .name(partRequest.getTopicName())
                            .type(TopicType.QUESTION)
                            .build()));
            
            // 2b. Create VstepWritingPart
            VstepWritingPart writingPart = VstepWritingPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .description(partRequest.getDescription())
                    .sample(partRequest.getSample())
                    .topicId(savedTopic.getId())
                    .section(savedSection)
                    .build();
            
            writingPartRepository.save(writingPart);
            log.info("Created Writing part {} with ID: {}", partRequest.getPartNumber(), writingPart.getId());
        }
        
        log.info("Writing section created successfully - ID: {}, parts: {}",
                savedSection.getId(), request.getParts().size());
        
        VstepSectionDetailResponse sectionDetail = VstepSectionDetailResponse.builder()
                .id(savedSection.getId())
                .skill(savedSection.getSkill())
                .durationMinutes(savedSection.getDurationMinutes())
                .name(savedSection.getName())
                .testId(savedSection.getTest() != null ? savedSection.getTest().getId() : null)
                .testName(savedSection.getTest() != null ? savedSection.getTest().getName() : null)
                .isStandalone(savedSection.getTest() == null)
                .totalParts(request.getParts().size())
                .totalQuestions(0)
                .build();
        
        return CreateVstepSectionResponse.builder()
                .message(Message.WRITING_SECTION_CREATE_SUCCESS)
                .section(sectionDetail)
                .build();
    }
    
    @Override
    @Transactional
    public CreateVstepSectionResponse createSpeakingSection(CreateSpeakingSectionRequest request) {
        log.info("Creating VSTEP Speaking section with {} parts", request.getParts().size());
        
        // 1. Create VstepSection with skill = S
        VstepSection.VstepSectionBuilder sectionBuilder = VstepSection.builder()
                .skill(EVstepSkill.S)
                .durationMinutes(request.getDurationMinutes())
                .name(request.getName());
        
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.S, null);
        if (test != null) {
            sectionBuilder.test(test);
        }
        
        VstepSection section = sectionBuilder.build();
        VstepSection savedSection = vstepSectionRepository.save(section);
        log.info("Created Speaking section with ID: {}", savedSection.getId());
        
        // 2. Process each part
        for (CreateSpeakingSectionRequest.SpeakingPartRequest partRequest : request.getParts()) {
            
            // 2a. Create or find Topic
            Topic savedTopic = topicRepository.findByNameAndType(partRequest.getTopicName(), TopicType.QUESTION)
                    .orElseGet(() -> topicRepository.save(Topic.builder()
                            .name(partRequest.getTopicName())
                            .type(TopicType.QUESTION)
                            .build()));
            
            // 2b. Create VstepSpeakingPart
            VstepSpeakingPart speakingPart = VstepSpeakingPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .name(partRequest.getName())
                    .description(partRequest.getDescription())
                    .transcriptSample(partRequest.getTranscriptSample())
                    .audioSampleUrl(partRequest.getAudioSampleUrl())
                    .topicId(savedTopic.getId())
                    .section(savedSection)
                    .build();
            
            speakingPartRepository.save(speakingPart);
            log.info("Created Speaking part {} with ID: {}", partRequest.getPartNumber(), speakingPart.getId());
        }
        
        log.info("Speaking section created successfully - ID: {}, parts: {}",
                savedSection.getId(), request.getParts().size());
        
        VstepSectionDetailResponse sectionDetail = VstepSectionDetailResponse.builder()
                .id(savedSection.getId())
                .skill(savedSection.getSkill())
                .durationMinutes(savedSection.getDurationMinutes())
                .name(savedSection.getName())
                .testId(savedSection.getTest() != null ? savedSection.getTest().getId() : null)
                .testName(savedSection.getTest() != null ? savedSection.getTest().getName() : null)
                .isStandalone(savedSection.getTest() == null)
                .totalParts(request.getParts().size())
                .totalQuestions(0)
                .build();
        
        return CreateVstepSectionResponse.builder()
                .message(Message.SPEAKING_SECTION_CREATE_SUCCESS)
                .section(sectionDetail)
                .build();
    }
    
    @Override
    @Transactional
    public Map<String, Object> assembleFullTest(AssembleVstepTestRequest request) {
        log.info("Assembling full VSTEP test: {}", request.getName());
        
        // 1. Validate all 4 sections exist and have correct skills
        VstepSection listeningSection = vstepSectionRepository.findById(request.getListeningSectionId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Listening section not found"));
        VstepSection readingSection = vstepSectionRepository.findById(request.getReadingSectionId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Reading section not found"));
        VstepSection writingSection = vstepSectionRepository.findById(request.getWritingSectionId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Writing section not found"));
        VstepSection speakingSection = vstepSectionRepository.findById(request.getSpeakingSectionId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Speaking section not found"));
        
        // Validate skill types
        if (listeningSection.getSkill() != EVstepSkill.L) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + listeningSection.getId() + " is not a Listening section");
        }
        if (readingSection.getSkill() != EVstepSkill.R) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + readingSection.getId() + " is not a Reading section");
        }
        if (writingSection.getSkill() != EVstepSkill.W) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + writingSection.getId() + " is not a Writing section");
        }
        if (speakingSection.getSkill() != EVstepSkill.S) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + speakingSection.getId() + " is not a Speaking section");
        }
        
        // Validate sections are standalone (not already linked to a test)
        if (listeningSection.getTest() != null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Listening section " + listeningSection.getId() + " is already linked to test " + listeningSection.getTest().getId());
        }
        if (readingSection.getTest() != null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Reading section " + readingSection.getId() + " is already linked to test " + readingSection.getTest().getId());
        }
        if (writingSection.getTest() != null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Writing section " + writingSection.getId() + " is already linked to test " + writingSection.getTest().getId());
        }
        if (speakingSection.getTest() != null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Speaking section " + speakingSection.getId() + " is already linked to test " + speakingSection.getTest().getId());
        }
        
        // 2. Create the Test entity
        Test test = Test.builder()
                .name(request.getName())
                .testLabel(ETestLabel.VSTEP)
                .attemptCount(0)
                .build();
        Test savedTest = testRepository.save(test);
        log.info("Created test with ID: {}", savedTest.getId());
        
        // 3. Link all sections to the test
        listeningSection.setTest(savedTest);
        readingSection.setTest(savedTest);
        writingSection.setTest(savedTest);
        speakingSection.setTest(savedTest);
        
        vstepSectionRepository.save(listeningSection);
        vstepSectionRepository.save(readingSection);
        vstepSectionRepository.save(writingSection);
        vstepSectionRepository.save(speakingSection);
        
        log.info("Assembled full VSTEP test '{}' with sections L={}, R={}, W={}, S={}",
                savedTest.getName(), listeningSection.getId(), readingSection.getId(),
                writingSection.getId(), speakingSection.getId());
        
        // 4. Build response
        Map<String, Object> result = new java.util.LinkedHashMap<>();
        result.put("test_id", savedTest.getId());
        result.put("test_name", savedTest.getName());
        result.put("listening_section_id", listeningSection.getId());
        result.put("reading_section_id", readingSection.getId());
        result.put("writing_section_id", writingSection.getId());
        result.put("speaking_section_id", speakingSection.getId());
        return result;
    }
    
    @Override
    @Transactional(readOnly = true)
    public VstepSectionListResponse getAllVstepSections(
            EVstepSkill skill,
            Long testId,
            Boolean standalone,
            String status,
            String search,
            Pageable pageable,
            Long userId
    ) {
        log.info("Getting VSTEP sections - skill: {}, testId: {}, standalone: {}, status: {}, search: {}, page: {}, size: {}",
                skill, testId, standalone, status, search, pageable.getPageNumber(), pageable.getPageSize());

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
    public VstepSectionDetailResponse updateListeningSection(Long id, UpdateListeningSectionRequest request, List<org.springframework.web.multipart.MultipartFile> audioFiles) {
        log.info("Updating VSTEP Listening section with ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        if (section.getSkill() != EVstepSkill.L) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Listening section");
        }
        
        // 1. Update basic section info
        section.setName(request.getName());
        section.setDurationMinutes(request.getDurationMinutes());
        
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.L, section.getId());
        section.setTest(test);
        VstepSection updatedSection = vstepSectionRepository.save(section);
        
        // 2. Delete existing parts (cascade will often handle questions, but we must delete transcripts manually)
        List<VstepListeningPart> oldParts = listeningPartRepository.findBySectionId(section.getId());
        List<Long> oldTranscriptIds = new ArrayList<>();
        for (VstepListeningPart oldPart : oldParts) {
            if (oldPart.getParagraph1() != null) oldTranscriptIds.add(oldPart.getParagraph1());
            if (oldPart.getParagraph2() != null) oldTranscriptIds.add(oldPart.getParagraph2());
            if (oldPart.getParagraph3() != null) oldTranscriptIds.add(oldPart.getParagraph3());
        }
        listeningPartRepository.deleteAll(oldParts); // questions should be removed by cascade
        if (!oldTranscriptIds.isEmpty()) {
            transcriptRepository.deleteAllById(oldTranscriptIds);
        }
        
        // 3. Recreate parts and questions
        int totalQuestions = 0;
        int fileIndex = 0;
        List<UpdateListeningSectionRequest.ListeningPartUpdateRequest> partRequests = request.getParts();
        for (UpdateListeningSectionRequest.ListeningPartUpdateRequest partRequest : partRequests) {
            
            // Handle Audio URL
            String audioUrl;
            if (partRequest.isKeepOldAudio() || (partRequest.getExistingAudioUrl() != null && !partRequest.getExistingAudioUrl().isEmpty())) {
                audioUrl = partRequest.getExistingAudioUrl();
            } else {
                if (audioFiles != null && fileIndex < audioFiles.size()) {
                    org.springframework.web.multipart.MultipartFile newAudioFile = audioFiles.get(fileIndex);
                    audioUrl = saveAudioFile(newAudioFile, updatedSection.getId(), partRequest.getPartNumber());
                    fileIndex++;
                } else {
                    throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Missing new audio file for part " + partRequest.getPartNumber());
                }
            }
            
            // Save transcripts
            Long paragraph1Id = null;
            Long paragraph2Id = null;
            Long paragraph3Id = null;
            if (partRequest.getTranscripts() != null && !partRequest.getTranscripts().isEmpty()) {
                List<UpdateListeningSectionRequest.TranscriptUpdateRequest> transcripts = partRequest.getTranscripts();
                if (transcripts.size() > 3) throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Max 3 transcripts per part");
                
                if (transcripts.size() >= 1) {
                    paragraph1Id = transcriptRepository.save(VstepListeningPartTranscript.builder()
                            .topic(transcripts.get(0).getTopic()).transcript(transcripts.get(0).getTranscript()).build()).getId();
                }
                if (transcripts.size() >= 2) {
                    paragraph2Id = transcriptRepository.save(VstepListeningPartTranscript.builder()
                            .topic(transcripts.get(1).getTopic()).transcript(transcripts.get(1).getTranscript()).build()).getId();
                }
                if (transcripts.size() >= 3) {
                    paragraph3Id = transcriptRepository.save(VstepListeningPartTranscript.builder()
                            .topic(transcripts.get(2).getTopic()).transcript(transcripts.get(2).getTranscript()).build()).getId();
                }
            }
            
            VstepListeningPart listeningPart = VstepListeningPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .audioUrl(audioUrl)
                    .paragraph1(paragraph1Id)
                    .paragraph2(paragraph2Id)
                    .paragraph3(paragraph3Id)
                    .section(updatedSection)
                    .build();
            VstepListeningPart savedPart = listeningPartRepository.save(listeningPart);
            
            // Save questions
            if (partRequest.getQuestions() != null && !partRequest.getQuestions().isEmpty()) {
                List<MultipleChoiceQuestion> questions = new ArrayList<>();
                for (UpdateListeningSectionRequest.QuestionUpdateRequest qRequest : partRequest.getQuestions()) {
                    questions.add(MultipleChoiceQuestion.builder()
                            .question(qRequest.getQuestion())
                            .optionA(qRequest.getOptionA())
                            .optionB(qRequest.getOptionB())
                            .optionC(qRequest.getOptionC())
                            .optionD(qRequest.getOptionD())
                            .correctAnswer(qRequest.getCorrectAnswer())
                            .explanation(qRequest.getExplanation())
                            .questionNumber(qRequest.getQuestionNumber())
                            .type(EMcqType.L)
                            .partId(savedPart.getId())
                            .build());
                }
                multipleChoiceQuestionRepository.saveAll(questions);
                totalQuestions += questions.size();
            }
        }
        
        log.info("Updated Listening section ID: {}, parts: {}, questions: {}", updatedSection.getId(), partRequests.size(), totalQuestions);
        return mapToDetailResponseWithoutParts(updatedSection);
    }
    
    @Override
    @Transactional
    public VstepSectionDetailResponse updateReadingSection(Long id, UpdateReadingSectionRequest request) {
        log.info("Updating VSTEP Reading section with ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        if (section.getSkill() != EVstepSkill.R) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Reading section");
        }
        
        section.setName(request.getName());
        section.setDurationMinutes(request.getDurationMinutes());
        
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.R, section.getId());
        section.setTest(test);
        VstepSection updatedSection = vstepSectionRepository.save(section);
        
        // Delete old parts and their cascades
        List<VstepReadingPart> oldParts = readingPartRepository.findBySectionId(section.getId());
        readingPartRepository.deleteAll(oldParts);
        
        // Recreate parts and questions
        int totalQuestions = 0;
        List<UpdateReadingSectionRequest.ReadingPartUpdateRequest> partRequests = request.getParts();
        for (UpdateReadingSectionRequest.ReadingPartUpdateRequest partRequest : partRequests) {
            VstepReadingPart readingPart = VstepReadingPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .topic(partRequest.getTopic())
                    .passage(partRequest.getPassage())
                    .section(updatedSection)
                    .build();
            VstepReadingPart savedPart = readingPartRepository.save(readingPart);
            
            if (partRequest.getQuestions() != null && !partRequest.getQuestions().isEmpty()) {
                List<MultipleChoiceQuestion> questions = new ArrayList<>();
                for (UpdateReadingSectionRequest.QuestionUpdateRequest qRequest : partRequest.getQuestions()) {
                    questions.add(MultipleChoiceQuestion.builder()
                            .question(qRequest.getQuestion())
                            .optionA(qRequest.getOptionA())
                            .optionB(qRequest.getOptionB())
                            .optionC(qRequest.getOptionC())
                            .optionD(qRequest.getOptionD())
                            .correctAnswer(qRequest.getCorrectAnswer())
                            .explanation(qRequest.getExplanation())
                            .questionNumber(qRequest.getQuestionNumber())
                            .type(EMcqType.R)
                            .partId(savedPart.getId())
                            .build());
                }
                multipleChoiceQuestionRepository.saveAll(questions);
                totalQuestions += questions.size();
            }
        }
        
        log.info("Updated Reading section ID: {}, parts: {}, questions: {}", updatedSection.getId(), partRequests.size(), totalQuestions);
        return mapToDetailResponseWithoutParts(updatedSection);
    }
    
    @Override
    @Transactional
    public VstepSectionDetailResponse updateWritingSection(Long id, UpdateWritingSectionRequest request) {
        log.info("Updating VSTEP Writing section with ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        if (section.getSkill() != EVstepSkill.W) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Writing section");
        }
        
        section.setName(request.getName());
        section.setDurationMinutes(request.getDurationMinutes());
        
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.W, section.getId());
        section.setTest(test);
        VstepSection updatedSection = vstepSectionRepository.save(section);
        
        List<VstepWritingPart> oldParts = writingPartRepository.findBySectionId(section.getId());
        // Do not delete topics, just the parts so topics can be reused
        writingPartRepository.deleteAll(oldParts);
        
        // Recreate parts
        for (UpdateWritingSectionRequest.WritingPartUpdateRequest partRequest : request.getParts()) {
            Topic savedTopic = topicRepository.findByNameAndType(partRequest.getTopicName(), TopicType.QUESTION)
                    .orElseGet(() -> topicRepository.save(Topic.builder()
                            .name(partRequest.getTopicName())
                            .type(TopicType.QUESTION)
                            .build()));
                    
            writingPartRepository.save(VstepWritingPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .description(partRequest.getDescription())
                    .sample(partRequest.getSample())
                    .topicId(savedTopic.getId())
                    .section(updatedSection)
                    .build());
        }
        
        return mapToDetailResponseWithoutParts(updatedSection);
    }
    
    @Override
    @Transactional
    public VstepSectionDetailResponse updateSpeakingSection(Long id, UpdateSpeakingSectionRequest request) {
        log.info("Updating VSTEP Speaking section with ID: {}", id);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        if (section.getSkill() != EVstepSkill.S) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Section " + id + " is not a Speaking section");
        }
        
        section.setName(request.getName());
        section.setDurationMinutes(request.getDurationMinutes());
        
        Test test = validateAndGetTest(request.getTestId(), EVstepSkill.S, section.getId());
        section.setTest(test);
        VstepSection updatedSection = vstepSectionRepository.save(section);
        
        List<VstepSpeakingPart> oldParts = speakingPartRepository.findBySectionId(section.getId());
        // Do not delete topics, just the parts so topics can be reused
        speakingPartRepository.deleteAll(oldParts);
        
        // Recreate parts
        for (UpdateSpeakingSectionRequest.SpeakingPartUpdateRequest partRequest : request.getParts()) {
            Topic savedTopic = topicRepository.findByNameAndType(partRequest.getTopicName(), TopicType.QUESTION)
                    .orElseGet(() -> topicRepository.save(Topic.builder()
                            .name(partRequest.getTopicName())
                            .type(TopicType.QUESTION)
                            .build()));
                    
            String audioSampleUrl = partRequest.isKeepOldAudio() ? partRequest.getExistingAudioUrl() : null; // Note: Currently not supporting multipart audio update for Speaking
            
            speakingPartRepository.save(VstepSpeakingPart.builder()
                    .partNumber(partRequest.getPartNumber())
                    .name(partRequest.getName())
                    .description(partRequest.getDescription())
                    .transcriptSample(partRequest.getTranscriptSample())
                    .audioSampleUrl(audioSampleUrl)
                    .topicId(savedTopic.getId())
                    .section(updatedSection)
                    .build());
        }
        
        return mapToDetailResponseWithoutParts(updatedSection);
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
                
        // Fetch user history for this section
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
            default -> {
                throw new IllegalArgumentException("Unsupported skill type: " + section.getSkill());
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
                
                List<Long> topicIds = writingParts.stream()
                        .map(VstepWritingPart::getTopicId)
                        .filter(java.util.Objects::nonNull)
                        .distinct()
                        .toList();
                        
                Map<Long, String> topicMap = new HashMap<>();
                if (!topicIds.isEmpty()) {
                    topicRepository.findAllById(topicIds).forEach(
                        topic -> topicMap.put(topic.getId(), topic.getName())
                    );
                }
                
                for (VstepWritingPart part : writingParts) {
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                            .id(part.getId())
                            .sectionId(section.getId())
                            .sectionSkill(skill.name())
                            .partNumber(part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : null)
                            .topic(part.getTopicId() != null ? topicMap.get(part.getTopicId()) : null)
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
                
                List<Long> topicIds = speakingParts.stream()
                        .map(VstepSpeakingPart::getTopicId)
                        .filter(java.util.Objects::nonNull)
                        .distinct()
                        .toList();
                        
                Map<Long, String> topicMap = new HashMap<>();
                if (!topicIds.isEmpty()) {
                    topicRepository.findAllById(topicIds).forEach(
                        topic -> topicMap.put(topic.getId(), topic.getName())
                    );
                }
                
                for (VstepSpeakingPart part : speakingParts) {
                    parts.add(VstepSectionDetailResponse.PartDetail.builder()
                            .id(part.getId())
                            .sectionId(section.getId())
                            .sectionSkill(skill.name())
                            .partNumber(part.getPartNumber() != null ? Integer.parseInt(part.getPartNumber()) : null)
                            .topic(part.getTopicId() != null ? topicMap.get(part.getTopicId()) : null)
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
    
    /**
     * Helper method to validate test and unlink any existing section of the same skill.
     *
     * @param testId The test ID to link to.
     * @param skill The skill of the section being linked.
     * @param currentSectionId The ID of the section currently being created/updated.
     * @return The validated Test entity, or null if testId is null.
     */
    private Test validateAndGetTest(Long testId, EVstepSkill skill, Long currentSectionId) {
        if (testId == null) {
            return null;
        }

        Test test = testRepository.findById(testId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.TEST_NOT_FOUND));

        if (test.getTestLabel() != ETestLabel.VSTEP) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Test with ID " + testId + " is not a VSTEP test");
        }

        // Find existing section with the same skill in this test
        List<VstepSection> testSections = vstepSectionRepository.findByTestId(testId);
        VstepSection existingSection = testSections.stream()
                .filter(s -> s.getSkill() == skill)
                .findFirst()
                .orElse(null);

        // If an existing section is found and it's not the one we're currently updating, unlink it
        if (existingSection != null && (currentSectionId == null || !existingSection.getId().equals(currentSectionId))) {
            existingSection.setTest(null);
            vstepSectionRepository.save(existingSection);
            log.info("Unlinked existing {} section (ID: {}) from test (ID: {})", skill, existingSection.getId(), testId);
        }

        return test;
    }
}
