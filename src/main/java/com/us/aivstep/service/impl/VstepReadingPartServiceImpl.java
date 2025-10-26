package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.vstep.CreateReadingPartRequest;
import com.us.aivstep.dto.vstep.ReadingPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateReadingPartRequest;
import com.us.aivstep.entity.VstepReadingPart;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.exception.ResourceNotFoundException;
import com.us.aivstep.repository.VstepReadingPartRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.service.VstepReadingPartService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Implementation of VstepReadingPartService.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VstepReadingPartServiceImpl implements VstepReadingPartService {

    private final VstepReadingPartRepository readingPartRepository;
    private final VstepSectionRepository sectionRepository;

    @Override
    @Transactional
    public ReadingPartDetailResponse createReadingPart(CreateReadingPartRequest request) {
        log.info("Creating reading part for section ID: {}", request.getSectionId());

        // Verify section exists
        VstepSection section = sectionRepository.findById(request.getSectionId())
                .orElseThrow(() -> new ResourceNotFoundException(
                        String.format(Message.SECTION_NOT_FOUND, request.getSectionId())));

        // Create reading part
        VstepReadingPart part = VstepReadingPart.builder()
                .section(section)
                .partNumber(request.getPartNumber().toString())
                .passage(request.getPassage())
                .topic(request.getTopic())
                .build();

        VstepReadingPart savedPart = readingPartRepository.save(part);
        log.info("Created reading part with ID: {}", savedPart.getId());

        return ReadingPartDetailResponse.fromEntity(savedPart);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ReadingPartDetailResponse> getAllReadingParts(Long sectionId, Pageable pageable) {
        log.info("Getting reading parts - sectionId: {}, page: {}", sectionId, pageable.getPageNumber());

        Page<VstepReadingPart> parts;
        if (sectionId != null) {
            parts = readingPartRepository.findBySectionId(sectionId, pageable);
        } else {
            parts = readingPartRepository.findAll(pageable);
        }

        return parts.map(ReadingPartDetailResponse::fromEntity);
    }

    @Override
    @Transactional(readOnly = true)
    public ReadingPartDetailResponse getReadingPartById(Long id) {
        log.info("Getting reading part by ID: {}", id);

        VstepReadingPart part = readingPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        String.format("Reading part not found with ID: %d", id)));

        return ReadingPartDetailResponse.fromEntity(part);
    }

    @Override
    @Transactional
    public ReadingPartDetailResponse updateReadingPart(Long id, UpdateReadingPartRequest request) {
        log.info("Updating reading part ID: {}", id);

        VstepReadingPart part = readingPartRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        String.format("Reading part not found with ID: %d", id)));

        // Update fields if provided
        if (request.getPartNumber() != null) {
            part.setPartNumber(request.getPartNumber().toString());
        }
        if (request.getPassage() != null) {
            part.setPassage(request.getPassage());
        }
        if (request.getTopic() != null) {
            part.setTopic(request.getTopic());
        }

        VstepReadingPart updatedPart = readingPartRepository.save(part);
        log.info("Updated reading part ID: {}", id);

        return ReadingPartDetailResponse.fromEntity(updatedPart);
    }

    @Override
    @Transactional
    public void deleteReadingPart(Long id) {
        log.info("Deleting reading part ID: {}", id);

        if (!readingPartRepository.existsById(id)) {
            throw new ResourceNotFoundException(
                    String.format("Reading part not found with ID: %d", id));
        }

        readingPartRepository.deleteById(id);
        log.info("Deleted reading part ID: {}", id);
    }
}
