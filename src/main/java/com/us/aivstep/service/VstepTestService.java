package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.UpdateVstepTestRequest;
import com.us.aivstep.dto.vstep.VstepTestDetailResponse;
import com.us.aivstep.dto.vstep.VstepTestListResponse;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for VSTEP test management operations.
 */
public interface VstepTestService {
    
    
    
    /**
     * Get paginated list of VSTEP tests.
     *
     * @param pageable pagination information
     * @param userId the current user ID
     * @return VstepTestListResponse with paginated tests
     */
    VstepTestListResponse getAllVstepTests(
            String status,
            String search,
            String sortBy,
            String sortDir,
            Pageable pageable,
            Long userId);
    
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
    
}
