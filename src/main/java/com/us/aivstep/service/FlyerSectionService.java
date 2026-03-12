package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.FlyerSectionAdminDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionDetailResponse;
import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for Flyer Section operations.
 */
public interface FlyerSectionService {
    

    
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
            String status,
            String search,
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
     * Get a Flyer section by ID with detailed questions and answers.
     * Intended for Admin use.
     *
     * @param id section ID
     * @return detailed section info including questions, answer choices, and correct answers
     */
    FlyerSectionAdminDetailResponse getSectionDetailWithAnswers(Long id);
    

}
