package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.FlyerTestDetailResponse;
import com.us.aivstep.dto.flyer.FlyerTestListResponse;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for Flyer test management operations.
 */
public interface FlyerTestService {
    

    
    /**
     * Get paginated list of Flyer tests.
     *
     * @param pageable pagination information
     * @param userId the current user ID
     * @return FlyerTestListResponse with paginated tests
     */
    FlyerTestListResponse getAllFlyerTests(
            String status,
            String search,
            String sortBy,
            String sortDir,
            Pageable pageable,
            Long userId);
    
    /**
     * Get Flyer test detail by ID.
     *
     * @param testId the test ID
     * @param userId the current user ID
     * @return FlyerTestDetailResponse with test details and sections
     */
    FlyerTestDetailResponse getFlyerTestById(Long testId, Long userId);
    
    /**
     * Get Flyer test full details (with all questions).
     *
     * @param testId the test ID
     * @return FlyerTestDetailResponse with full test details
     */
    FlyerTestDetailResponse getFlyerTestFull(Long testId);
    

}
