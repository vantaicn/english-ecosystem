package com.us.aivstep.service;

import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeHistoryResponse;
import com.us.aivstep.dto.flyer.sectionpractice.FlyerSectionPracticeResultResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerListeningPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerReadingWritingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSectionPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.StartFlyerSpeakingPracticeResponse;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeRequest;
import com.us.aivstep.dto.flyer.sectionpractice.SubmitFlyerSectionPracticeResponse;

/**
 * Service interface for Flyer section practice operations.
 */
public interface FlyerSectionPracticeService {
    
    /**
     * Start a new section practice session (generic - will be deprecated).
     * @deprecated Use skill-specific methods instead: startListeningPractice, 
     *             startReadingWritingPractice, or startSpeakingPractice
     */
    @Deprecated
    StartFlyerSectionPracticeResponse startPractice(
            StartFlyerSectionPracticeRequest request, Long userId);
    
    /**
     * Start Listening practice session.
     */
    StartFlyerListeningPracticeResponse startListeningPractice(
            StartFlyerSectionPracticeRequest request, Long userId);
    
    /**
     * Start Reading & Writing practice session.
     */
    StartFlyerReadingWritingPracticeResponse startReadingWritingPractice(
            StartFlyerSectionPracticeRequest request, Long userId);
    
    /**
     * Start Speaking practice session.
     */
    StartFlyerSpeakingPracticeResponse startSpeakingPractice(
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
