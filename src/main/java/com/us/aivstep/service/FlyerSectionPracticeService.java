package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeHistoryResponse;
import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeResultResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeResponse;

/**
 * Service interface for Flyer section practice operations.
 */
public interface FlyerSectionPracticeService {
    
    /**
     * Start a new section practice session.
     */
    StartFlyerSectionPracticeResponse startPractice(
            StartFlyerSectionPracticeRequest request, Long userId);
    
    /**
     * Submit section practice answers.
     */
    SubmitFlyerSectionPracticeResponse submitPractice(
            Long historyId, 
            SubmitFlyerSectionPracticeRequest request, 
            Long userId);
    
    /**
     * Get detailed results for a completed section practice.
     */
    FlyerSectionPracticeResultResponse getDetailedResults(
            Long historyId, Long userId);
    
    /**
     * Cancel an in-progress section practice.
     */
    void cancelPractice(Long historyId, Long userId);
    
    /**
     * Get paginated practice history.
     */
    FlyerSectionPracticeHistoryResponse getPracticeHistory(
            Long userId, Long sectionId, int page, int size);
}
