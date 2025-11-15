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
     * @param historyId the history ID (used as session ID)
     * @param skill optional skill filter
     * @param partNumber optional part number filter
     * @return practice content
     */
    Object getPracticeContent(Long historyId, EVstepSkill skill, Integer partNumber);
    
    /**
     * Submit practice answers.
     *
     * @param historyId the history ID (used as session ID)
     * @param request the submit request
     * @param userId the user ID
     * @return SubmitPracticeResponse with results
     */
    SubmitPracticeResponse submitPractice(Long historyId, SubmitPracticeRequest request, Long userId);
    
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
     * @param historyId the history ID (used as session ID)
     * @param userId the user ID
     */
    void cancelPractice(Long historyId, Long userId);
    
    /**
     * Get practice history list for a user.
     *
     * @param userId the user ID
     * @param page page number
     * @param size page size
     * @return paginated practice history
     */
    Object getPracticeHistory(Long userId, int page, int size);
}
