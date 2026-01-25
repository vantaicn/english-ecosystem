package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.CreateFlyerTestRequest;
import com.us.aivstep.dto.flyer.CreateFlyerTestResponse;
import com.us.aivstep.dto.flyer.FlyerTestDetailResponse;
import com.us.aivstep.dto.flyer.FlyerTestListResponse;
import com.us.aivstep.dto.flyer.UpdateFlyerTestRequest;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for Flyer test management operations.
 */
public interface FlyerTestService {
    
    /**
     * Create a new Flyer test with sections.
     *
     * @param request the test creation request
     * @return CreateFlyerTestResponse with created test info
     */
    CreateFlyerTestResponse createFlyerTest(CreateFlyerTestRequest request);
    
    /**
     * Get paginated list of Flyer tests.
     *
     * @param pageable pagination information
     * @param userId the current user ID
     * @return FlyerTestListResponse with paginated tests
     */
    FlyerTestListResponse getAllFlyerTests(Pageable pageable, Long userId);
    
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
    
    /**
     * Update Flyer test basic information.
     *
     * @param testId the test ID
     * @param request the update request
     * @return updated FlyerTestDetailResponse
     */
    FlyerTestDetailResponse updateFlyerTest(Long testId, UpdateFlyerTestRequest request);
    
    /**
     * Delete Flyer test (soft delete).
     *
     * @param testId the test ID
     */
    void deleteFlyerTest(Long testId);
}
