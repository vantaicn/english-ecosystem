package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.CreateFlyerSectionRequest;
import com.us.aivstep.dto.flyer.CreateFlyerSectionResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.dto.flyer.UpdateFlyerSectionRequest;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for Flyer Section operations.
 */
public interface FlyerSectionService {
    
    /**
     * Create a new Flyer section.
     *
     * @param request the section creation request
     * @return response containing created section details
     */
    CreateFlyerSectionResponse createFlyerSection(CreateFlyerSectionRequest request);
    
    /**
     * Get all Flyer sections with optional filters.
     *
     * @param skill optional skill filter
     * @param testId optional test ID filter
     * @param standalone optional standalone filter
     * @param pageable pagination parameters
     * @param userId user ID for progress tracking (optional)
     * @return paginated list of sections
     */
    FlyerSectionListResponse getAllFlyerSections(
            EFlyerSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable,
            Long userId
    );
    
    /**
     * Get a Flyer section by ID.
     * Returns basic section info with user attempt history.
     *
     * @param id section ID
     * @param userId user ID for progress tracking (optional)
     * @return section overview response with user histories
     */
    FlyerSectionDetailResponse getFlyerSectionById(Long id, Long userId);
    
    /**
     * Update a Flyer section.
     *
     * @param id section ID
     * @param request the section update request
     * @return updated section details
     */
    FlyerSectionDetailResponse updateFlyerSection(Long id, UpdateFlyerSectionRequest request);
    
    /**
     * Delete a Flyer section (hard delete).
     *
     * @param id section ID
     */
    void deleteFlyerSection(Long id);
}
