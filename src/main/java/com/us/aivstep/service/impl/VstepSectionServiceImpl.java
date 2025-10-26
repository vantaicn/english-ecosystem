package com.us.aivstep.service.impl;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.vstep.CreateVstepSectionRequest;
import com.us.aivstep.dto.vstep.CreateVstepSectionResponse;
import com.us.aivstep.dto.vstep.ListeningPartDetailResponse;
import com.us.aivstep.dto.vstep.ReadingPartDetailResponse;
import com.us.aivstep.dto.vstep.SpeakingPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateVstepSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.dto.vstep.VstepSectionOverviewResponse;
import com.us.aivstep.dto.vstep.WritingPartDetailResponse;
import com.us.aivstep.entity.Test;
import com.us.aivstep.entity.VstepSection;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.repository.TestRepository;
import com.us.aivstep.repository.VstepListeningPartRepository;
import com.us.aivstep.repository.VstepReadingPartRepository;
import com.us.aivstep.repository.VstepSectionRepository;
import com.us.aivstep.repository.VstepSpeakingPartRepository;
import com.us.aivstep.repository.VstepWritingPartRepository;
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
    private final VstepListeningPartRepository listeningPartRepository;
    private final VstepReadingPartRepository readingPartRepository;
    private final VstepWritingPartRepository writingPartRepository;
    private final VstepSpeakingPartRepository speakingPartRepository;
    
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
        // Fetch all parts for this section
        List<ListeningPartDetailResponse> listeningParts = listeningPartRepository
                .findBySectionId(section.getId()).stream()
                .map(ListeningPartDetailResponse::fromEntity)
                .toList();
        
        List<ReadingPartDetailResponse> readingParts = readingPartRepository
                .findBySectionId(section.getId()).stream()
                .map(ReadingPartDetailResponse::fromEntity)
                .toList();
        
        List<WritingPartDetailResponse> writingParts = writingPartRepository
                .findBySectionId(section.getId()).stream()
                .map(WritingPartDetailResponse::fromEntity)
                .toList();
        
        List<SpeakingPartDetailResponse> speakingParts = speakingPartRepository
                .findBySectionId(section.getId()).stream()
                .map(SpeakingPartDetailResponse::fromEntity)
                .toList();
        
        // Calculate totals
        int totalParts = listeningParts.size() + readingParts.size() 
                + writingParts.size() + speakingParts.size();
        
        int totalQuestions = listeningParts.stream()
                .mapToInt(ListeningPartDetailResponse::getQuestionCount)
                .sum()
                + readingParts.stream()
                .mapToInt(ReadingPartDetailResponse::getQuestionCount)
                .sum();
        
        return VstepSectionDetailResponse.builder()
                .id(section.getId())
                .skill(section.getSkill())
                .durationMinutes(section.getDurationMinutes())
                .name(section.getName())
                .testId(section.getTest() != null ? section.getTest().getId() : null)
                .testName(section.getTest() != null ? section.getTest().getName() : null)
                .isStandalone(section.getTest() == null)
                .listeningParts(listeningParts)
                .readingParts(readingParts)
                .writingParts(writingParts)
                .speakingParts(speakingParts)
                .totalParts(totalParts)
                .totalQuestions(totalQuestions)
                .build();
    }
}
