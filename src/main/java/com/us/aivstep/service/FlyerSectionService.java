package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.FlyerSectionListResponse;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.util.List;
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
     * @return paginated list of sections
     */
    FlyerSectionListResponse getAllFlyerSections(
            EFlyerSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable
    );
    
    /**
     * Get a Flyer section by ID with optional part filtering.
     *
     * @param id section ID
     * @param partNumbers optional list of part numbers to include. 
     *                    If null or empty, returns section info without parts.
     * @param includeAnswers whether to include answers in the response (default: true).
     *                       Set to false for practice mode (students).
     * @return section overview or detail response
     */
    Object getFlyerSectionById(Long id, List<Integer> partNumbers, Boolean includeAnswers);
}
