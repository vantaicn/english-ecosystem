package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.practice.StartPracticeRequest;
import com.us.aivstep.dto.vstep.practice.StartPracticeResponse;
import com.us.aivstep.dto.vstep.practice.SubmitPracticeRequest;
import com.us.aivstep.dto.vstep.practice.SubmitPracticeResponse;
import com.us.aivstep.enums.vstep.EVstepSkill;

/**
 * Service interface for VSTEP practice operations.
 */
public interface VstepPracticeService {
    
    /**
     * Start a new practice session.
     *
     * @param request the start practice request
     * @param userId the user ID
     * @return StartPracticeResponse with session details
     */
    StartPracticeResponse startPractice(StartPracticeRequest request, Long userId);
    
    /**
     * Get practice content for a session.
     *
     * @param sessionId the session ID
     * @param skill optional skill filter
     * @param partNumber optional part number filter
     * @return practice content
     */
    Object getPracticeContent(String sessionId, EVstepSkill skill, Integer partNumber);
    
    /**
     * Submit practice answers.
     *
     * @param sessionId the session ID
     * @param request the submit request
     * @param userId the user ID
     * @return SubmitPracticeResponse with results
     */
    SubmitPracticeResponse submitPractice(String sessionId, SubmitPracticeRequest request, Long userId);
    
    /**
     * Get detailed results for a completed practice.
     *
     * @param historyId the history ID
     * @param includeReview include AI review
     * @param includeAnswers include user answers
     * @param includeExplanations include explanations
     * @param userId the user ID
     * @return detailed results
     */
    Object getDetailedResults(Long historyId, Boolean includeReview, 
                             Boolean includeAnswers, Boolean includeExplanations, Long userId);
    
    /**
     * Cancel an in-progress practice session.
     *
     * @param sessionId the session ID
     * @param userId the user ID
     */
    void cancelPractice(String sessionId, Long userId);
}
