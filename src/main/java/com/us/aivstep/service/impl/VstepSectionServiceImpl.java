package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.vstep.CreateVstepSectionRequest;
import com.us.aivstep.dto.vstep.CreateVstepSectionResponse;
import com.us.aivstep.dto.vstep.UpdateVstepSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.dto.vstep.VstepSectionOverviewResponse;
import com.us.aivstep.entity.Test;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.service.VstepSectionService;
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
 * Implementation of VstepSectionService.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VstepSectionServiceImpl implements VstepSectionService {
    
    private final VstepSectionRepository vstepSectionRepository;
    private final TestRepository testRepository;
    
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
                .section(mapToDetailResponse(savedSection))
                .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public VstepSectionListResponse getAllVstepSections(
            EVstepSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable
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
                .map(this::mapToOverviewResponse)
                .toList();
        
        return VstepSectionListResponse.builder()
                .sections(sections)
                .page(pageable.getPageNumber())
                .size(pageable.getPageSize())
                .total(sectionsPage.getTotalElements())
                .pages(sectionsPage.getTotalPages())
                .build();
    }
    
    @Override
    @Transactional(readOnly = true)
    public Object getVstepSectionById(Long id, boolean full) {
        log.info("Getting VSTEP section by ID: {}, full: {}", id, full);
        
        VstepSection section = vstepSectionRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, Message.SECTION_NOT_FOUND));
        
        if (full) {
            // TODO: Include parts when part entities are created
            return mapToDetailResponse(section);
        } else {
            return mapToOverviewResponse(section);
        }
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
        
        return mapToDetailResponse(updatedSection);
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
    private VstepSectionOverviewResponse mapToOverviewResponse(VstepSection section) {
        return VstepSectionOverviewResponse.builder()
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
     * Map VstepSection entity to detail response.
     */
    private VstepSectionDetailResponse mapToDetailResponse(VstepSection section) {
        return VstepSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                // TODO: Add parts list when part DTOs are created
                .build();
    }
}
