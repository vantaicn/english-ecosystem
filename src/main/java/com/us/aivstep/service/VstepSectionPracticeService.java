package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeHistoryResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeResultResponse;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeResponse;

/**
 * Service for VSTEP section practice operations.
 */
public interface VstepSectionPracticeService {
    
    /**
     * Start a new section practice session.
     * Returns all necessary information including questions for the user to start practicing.
     */
    StartSectionPracticeResponse startPractice(
        StartSectionPracticeRequest request, Long userId);
    
    /**
     * Submit section practice answers.
     */
    SubmitSectionPracticeResponse submitPractice(
        Long historyId, SubmitSectionPracticeRequest request, Long userId);
    
    /**
     * Get detailed results for a completed section practice.
     */
    SectionPracticeResultResponse getDetailedResults(Long historyId, Long userId);
    
    /**
     * Cancel an in-progress section practice.
     */
    void cancelPractice(Long historyId, Long userId);
    
    /**
     * Get section practice history for a user.
     */
    SectionPracticeHistoryResponse getPracticeHistory(
        Long userId, Long sectionId, int page, int size);
}
