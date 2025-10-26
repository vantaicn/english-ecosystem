package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.CreateVstepSectionRequest;
import com.us.aivstep.dto.vstep.CreateVstepSectionResponse;
import com.us.aivstep.dto.vstep.UpdateVstepSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.enums.vstep.EVstepSkill;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for VSTEP Section operations.
 */
public interface VstepSectionService {
    
    /**
     * Create a new VSTEP section.
     *
     * @param request the section creation request
     * @return response containing created section details
     */
    CreateVstepSectionResponse createVstepSection(CreateVstepSectionRequest request);
    
    /**
     * Get all VSTEP sections with optional filters.
     *
     * @param skill optional skill filter
     * @param testId optional test ID filter
     * @param standalone optional standalone filter
     * @param pageable pagination parameters
     * @return paginated list of sections
     */
    VstepSectionListResponse getAllVstepSections(
            EVstepSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable
    );
    
    /**
     * Get a VSTEP section by ID.
     *
     * @param id section ID
     * @param full whether to include full details (parts)
     * @return section overview or detail response
     */
    Object getVstepSectionById(Long id, boolean full);
    
    /**
     * Update a VSTEP section.
     *
     * @param id section ID
     * @param request the section update request
     * @return updated section details
     */
    VstepSectionDetailResponse updateVstepSection(Long id, UpdateVstepSectionRequest request);
    
    /**
     * Delete a VSTEP section (soft delete).
     *
     * @param id section ID
     */
    void deleteVstepSection(Long id);
}
