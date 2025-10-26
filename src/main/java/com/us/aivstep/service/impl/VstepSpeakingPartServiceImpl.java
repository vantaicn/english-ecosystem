package com.us.aivstep.service.impl;

import com.us.aivstep.dto.vstep.CreateSpeakingPartRequest;
import com.us.aivstep.dto.vstep.SpeakingPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateSpeakingPartRequest;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepSpeakingPart;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepSpeakingPartRepository;
import com.us.aivstep.service.VstepSpeakingPartService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of VstepSpeakingPartService.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VstepSpeakingPartServiceImpl implements VstepSpeakingPartService {

    private final VstepSpeakingPartRepository speakingPartRepository;
    private final VstepSectionRepository sectionRepository;

    @Override
    @Transactional
    public SpeakingPartDetailResponse createSpeakingPart(CreateSpeakingPartRequest request) {
        log.info("Creating speaking part for section ID: {}", request.getSectionId());

        // Validate section exists
        VstepSection section = sectionRepository.findById(request.getSectionId())
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Section not found with ID: " + request.getSectionId()));

        // Create speaking part entity
        VstepSpeakingPart speakingPart = new VstepSpeakingPart();
        speakingPart.setSection(section);
        speakingPart.setPartNumber(String.valueOf(request.getPartNumber()));
        speakingPart.setName(request.getName());
        speakingPart.setDescription(request.getDescription());
        speakingPart.setAudioSampleUrl(request.getAudioSampleUrl());
        speakingPart.setTranscriptSample(request.getTranscriptSample());
        speakingPart.setTopicId(request.getTopicId());

        VstepSpeakingPart savedPart = speakingPartRepository.save(speakingPart);
        log.info("Created speaking part with ID: {}", savedPart.getId());

        return SpeakingPartDetailResponse.fromEntity(savedPart);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<SpeakingPartDetailResponse> getAllSpeakingParts(Long sectionId, Pageable pageable) {
        log.info("Fetching speaking parts with sectionId: {}, page: {}, size: {}", 
                sectionId, pageable.getPageNumber(), pageable.getPageSize());

        Page<VstepSpeakingPart> speakingParts;
        if (sectionId != null) {
            speakingParts = speakingPartRepository.findBySectionId(sectionId, pageable);
        } else {
            speakingParts = speakingPartRepository.findAll(pageable);
        }

        return speakingParts.map(SpeakingPartDetailResponse::fromEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public SpeakingPartDetailResponse getSpeakingPartById(Long id) {
        log.info("Fetching speaking part by ID: {}", id);

        VstepSpeakingPart speakingPart = speakingPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Speaking part not found with ID: " + id));

        return SpeakingPartDetailResponse.fromEntity(speakingPart);
    }

    @Override
    @Transactional
    public SpeakingPartDetailResponse updateSpeakingPart(Long id, UpdateSpeakingPartRequest request) {
        log.info("Updating speaking part with ID: {}", id);

        VstepSpeakingPart speakingPart = speakingPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Speaking part not found with ID: " + id));

        // Update fields if provided
        if (request.getPartNumber() != null) {
            speakingPart.setPartNumber(String.valueOf(request.getPartNumber()));
        }
        if (request.getName() != null) {
            speakingPart.setName(request.getName());
        }
        if (request.getDescription() != null) {
            speakingPart.setDescription(request.getDescription());
        }
        if (request.getAudioSampleUrl() != null) {
            speakingPart.setAudioSampleUrl(request.getAudioSampleUrl());
        }
        if (request.getTranscriptSample() != null) {
            speakingPart.setTranscriptSample(request.getTranscriptSample());
        }
        if (request.getTopicId() != null) {
            speakingPart.setTopicId(request.getTopicId());
        }

        VstepSpeakingPart updatedPart = speakingPartRepository.save(speakingPart);
        log.info("Updated speaking part with ID: {}", updatedPart.getId());

        return SpeakingPartDetailResponse.fromEntity(updatedPart);
    }

    @Override
    @Transactional
    public void deleteSpeakingPart(Long id) {
        log.info("Deleting speaking part with ID: {}", id);

        if (!speakingPartRepository.existsById(id)) {
            throw new ResourceNotFoundException("Speaking part not found with ID: " + id);
        }

        speakingPartRepository.deleteById(id);
        log.info("Deleted speaking part with ID: {}", id);
    }
}
