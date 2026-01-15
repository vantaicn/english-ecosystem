package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestHistoryResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestResultResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.FlyerFullTestStatusResponse;
import com.us.aivstep.dto.flyer.fulltestpractice.StartFlyerFullTestPracticeRequest;
import com.us.aivstep.dto.flyer.fulltestpractice.StartFlyerFullTestPracticeResponse;

/**
 * Service interface for Flyer full test practice operations.
 */
public interface FlyerFullTestPracticeService {
    
    /**
     * Start a new full test practice session.
     */
    StartFlyerFullTestPracticeResponse startFullTest(
            StartFlyerFullTestPracticeRequest request, Long userId);
    
    /**
     * Get full test result with aggregated scores.
     */
    FlyerFullTestResultResponse getFullTestResult(
            Long fullTestHistoryId, Long userId);
    
    /**
     * Get full test status and progress.
     */
    FlyerFullTestStatusResponse getFullTestStatus(
            Long fullTestHistoryId, Long userId);
    
    /**
     * Cancel an in-progress full test.
     */
    void cancelFullTest(Long fullTestHistoryId, Long userId);
    
    /**
     * Get paginated history of full test attempts.
     */
    FlyerFullTestHistoryResponse getFullTestHistory(
            Long userId, int page, int size);
}
