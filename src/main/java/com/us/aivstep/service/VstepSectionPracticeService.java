package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeHistoryItem;
import com.us.aivstep.dto.vstep.sectionpractice.SectionPracticeResultResponse;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.StartSectionPracticeResponse;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeRequest;
import com.us.aivstep.dto.vstep.sectionpractice.SubmitSectionPracticeResponse;
import java.util.List;

/**
 * Service for VSTEP section practice operations.
 */
public interface VstepSectionPracticeService {
    
    /**
     * Start a new section practice session.
     */
    StartSectionPracticeResponse startPractice(
        StartSectionPracticeRequest request, Long userId);
    
    /**
     * Get practice content (questions) for a section.
     */
    Object getPracticeContent(Long historyId, Integer partNumber);
    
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
    List<SectionPracticeHistoryItem> getPracticeHistory(
        Long userId, Long sectionId, int page, int size);
}
