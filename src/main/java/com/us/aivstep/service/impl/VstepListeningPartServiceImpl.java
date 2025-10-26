package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.vstep.CreateListeningPartRequest;
import com.us.aivstep.dto.vstep.ListeningPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateListeningPartRequest;
import com.us.aivstep.entity.VstepListeningPart;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.VstepListeningPartRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.service.VstepListeningPartService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of VstepListeningPartService.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VstepListeningPartServiceImpl implements VstepListeningPartService {

    private final VstepListeningPartRepository listeningPartRepository;
    private final VstepSectionRepository sectionRepository;

    @Override
    @Transactional
    public ListeningPartDetailResponse createListeningPart(CreateListeningPartRequest request) {
        log.info("Creating listening part for section ID: {}", request.getSectionId());

        // Verify section exists
        VstepSection section = sectionRepository.findById(request.getSectionId())
                .orElseThrow(() -> new ResourceNotFoundException(
                        String.format(Message.SECTION_NOT_FOUND, request.getSectionId())));

        // Parse topics
        String[] topics = parseTopics(request.getTopics());

        // Create listening part
        VstepListeningPart part = VstepListeningPart.builder()
                .section(section)
                .partNumber(request.getPartNumber().toString())
                .audioUrl(request.getAudio())
                .transcript(request.getTranscript())
                .topic1(topics[0])
                .topic2(topics[1])
                .topic3(topics[2])
                .build();

        VstepListeningPart savedPart = listeningPartRepository.save(part);
        log.info("Created listening part with ID: {}", savedPart.getId());

        return ListeningPartDetailResponse.fromEntity(savedPart);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ListeningPartDetailResponse> getAllListeningParts(Long sectionId, Pageable pageable) {
        log.info("Getting listening parts - sectionId: {}, page: {}", sectionId, pageable.getPageNumber());

        Page<VstepListeningPart> parts;
        if (sectionId != null) {
            parts = listeningPartRepository.findBySectionId(sectionId, pageable);
        } else {
            parts = listeningPartRepository.findAll(pageable);
        }

        return parts.map(ListeningPartDetailResponse::fromEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public ListeningPartDetailResponse getListeningPartById(Long id) {
        log.info("Getting listening part by ID: {}", id);

        VstepListeningPart part = listeningPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        String.format("Listening part not found with ID: %d", id)));

        return ListeningPartDetailResponse.fromEntity(part);
    }

    @Override
    @Transactional
    public ListeningPartDetailResponse updateListeningPart(Long id, UpdateListeningPartRequest request) {
        log.info("Updating listening part ID: {}", id);

        VstepListeningPart part = listeningPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        String.format("Listening part not found with ID: %d", id)));

        // Update fields if provided
        if (request.getPartNumber() != null) {
            part.setPartNumber(request.getPartNumber().toString());
        }
        if (request.getAudio() != null) {
            part.setAudioUrl(request.getAudio());
        }
        if (request.getTranscript() != null) {
            part.setTranscript(request.getTranscript());
        }
        if (request.getTopics() != null) {
            String[] topics = parseTopics(request.getTopics());
            part.setTopic1(topics[0]);
            part.setTopic2(topics[1]);
            part.setTopic3(topics[2]);
        }

        VstepListeningPart updatedPart = listeningPartRepository.save(part);
        log.info("Updated listening part ID: {}", id);

        return ListeningPartDetailResponse.fromEntity(updatedPart);
    }

    @Override
    @Transactional
    public void deleteListeningPart(Long id) {
        log.info("Deleting listening part ID: {}", id);

        if (!listeningPartRepository.existsById(id)) {
            throw new ResourceNotFoundException(
                    String.format("Listening part not found with ID: %d", id));
        }

        listeningPartRepository.deleteById(id);
        log.info("Deleted listening part ID: {}", id);
    }

    /**
     * Parse comma-separated topics string into array of 3 topics.
     */
    private String[] parseTopics(String topicsStr) {
        String[] topics = new String[3];
        if (topicsStr != null && !topicsStr.trim().isEmpty()) {
            String[] parts = topicsStr.split(",");
            for (int i = 0; i < Math.min(parts.length, 3); i++) {
                topics[i] = parts[i].trim();
            }
        }
        return topics;
    }
}
