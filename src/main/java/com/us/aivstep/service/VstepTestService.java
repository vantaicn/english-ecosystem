package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.CreateVstepTestRequest;
import com.us.aivstep.dto.vstep.CreateVstepTestResponse;
import com.us.aivstep.dto.vstep.UpdateVstepTestRequest;
import com.us.aivstep.dto.vstep.VstepTestDetailResponse;
import com.us.aivstep.dto.vstep.VstepTestListResponse;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for VSTEP test management operations.
 */
public interface VstepTestService {
    
    /**
     * Create a new VSTEP test with sections.
     *
     * @param request the test creation request
     * @return CreateVstepTestResponse with created test info
     */
    CreateVstepTestResponse createVstepTest(CreateVstepTestRequest request);
    
    /**
     * Get paginated list of VSTEP tests.
     *
     * @param pageable pagination information
     * @param userId the current user ID
     * @return VstepTestListResponse with paginated tests
     */
    VstepTestListResponse getAllVstepTests(Pageable pageable, Long userId);
    
    /**
     * Get VSTEP test detail by ID.
     *
     * @param testId the test ID
     * @param userId the current user ID
     * @return VstepTestDetailResponse with test details and sections
     */
    VstepTestDetailResponse getVstepTestById(Long testId, Long userId);
    
    /**
     * Get VSTEP test full details (with all questions).
     *
     * @param testId the test ID
     * @return VstepTestDetailResponse with full test data
     */
    VstepTestDetailResponse getVstepTestFull(Long testId);
    
    /**
     * Update VSTEP test basic information.
     *
     * @param testId  the test ID
     * @param request the update request
     * @return VstepTestDetailResponse with updated test info
     */
    VstepTestDetailResponse updateVstepTest(Long testId, UpdateVstepTestRequest request);
    
    /**
     * Delete VSTEP test (soft delete).
     *
     * @param testId the test ID
     */
    void deleteVstepTest(Long testId);
}
