package com.us.aivstep.service.impl;

import com.us.aivstep.dto.vstep.CreateWritingPartRequest;
import com.us.aivstep.dto.vstep.UpdateWritingPartRequest;
import com.us.aivstep.dto.vstep.WritingPartDetailResponse;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.entity.VstepWritingPart;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepWritingPartRepository;
import com.us.aivstep.service.VstepWritingPartService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of VstepWritingPartService.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VstepWritingPartServiceImpl implements VstepWritingPartService {

    private final VstepWritingPartRepository writingPartRepository;
    private final VstepSectionRepository sectionRepository;

    @Override
    @Transactional
    public WritingPartDetailResponse createWritingPart(CreateWritingPartRequest request) {
        log.info("Creating writing part for section ID: {}", request.getSectionId());

        // Validate section exists
        VstepSection section = sectionRepository.findById(request.getSectionId())
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Section not found with ID: " + request.getSectionId()));

        // Create writing part entity
        VstepWritingPart writingPart = new VstepWritingPart();
        writingPart.setSection(section);
        writingPart.setPartNumber(String.valueOf(request.getPartNumber()));
        writingPart.setDescription(request.getDescription());
        writingPart.setSample(request.getSample());
        writingPart.setTopicId(request.getTopicId());

        VstepWritingPart savedPart = writingPartRepository.save(writingPart);
        log.info("Created writing part with ID: {}", savedPart.getId());

        return WritingPartDetailResponse.fromEntity(savedPart);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<WritingPartDetailResponse> getAllWritingParts(Long sectionId, Pageable pageable) {
        log.info("Fetching writing parts with sectionId: {}, page: {}, size: {}", 
                sectionId, pageable.getPageNumber(), pageable.getPageSize());

        Page<VstepWritingPart> writingParts;
        if (sectionId != null) {
            writingParts = writingPartRepository.findBySectionId(sectionId, pageable);
        } else {
            writingParts = writingPartRepository.findAll(pageable);
        }

        return writingParts.map(WritingPartDetailResponse::fromEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public WritingPartDetailResponse getWritingPartById(Long id) {
        log.info("Fetching writing part by ID: {}", id);

        VstepWritingPart writingPart = writingPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Writing part not found with ID: " + id));

        return WritingPartDetailResponse.fromEntity(writingPart);
    }

    @Override
    @Transactional
    public WritingPartDetailResponse updateWritingPart(Long id, UpdateWritingPartRequest request) {
        log.info("Updating writing part with ID: {}", id);

        VstepWritingPart writingPart = writingPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Writing part not found with ID: " + id));

        // Update fields if provided
        if (request.getPartNumber() != null) {
            writingPart.setPartNumber(String.valueOf(request.getPartNumber()));
        }
        if (request.getDescription() != null) {
            writingPart.setDescription(request.getDescription());
        }
        if (request.getSample() != null) {
            writingPart.setSample(request.getSample());
        }
        if (request.getTopicId() != null) {
            writingPart.setTopicId(request.getTopicId());
        }

        VstepWritingPart updatedPart = writingPartRepository.save(writingPart);
        log.info("Updated writing part with ID: {}", updatedPart.getId());

        return WritingPartDetailResponse.fromEntity(updatedPart);
    }

    @Override
    @Transactional
    public void deleteWritingPart(Long id) {
        log.info("Deleting writing part with ID: {}", id);

        if (!writingPartRepository.existsById(id)) {
            throw new ResourceNotFoundException("Writing part not found with ID: " + id);
        }

        writingPartRepository.deleteById(id);
        log.info("Deleted writing part with ID: {}", id);
    }
}
