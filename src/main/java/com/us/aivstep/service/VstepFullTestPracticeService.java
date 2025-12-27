package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.fulltestpractice.FullTestHistoryResponse;
import com.us.aivstep.dto.vstep.fulltestpractice.FullTestResultResponse;
import com.us.aivstep.dto.vstep.fulltestpractice.FullTestStatusResponse;
import com.us.aivstep.dto.vstep.fulltestpractice.StartFullTestPracticeRequest;
import com.us.aivstep.dto.vstep.fulltestpractice.StartFullTestPracticeResponse;

/**
 * Service interface for Full VSTEP Test Practice operations.
 *
 * <p>This service manages full test attempts where users take all 4 sections
 * (Listening, Reading, Writing, Speaking) in sequence. It creates the
 * FullVstepTestHistory but delegates individual section practice to
 * VstepSectionPracticeService.
 */
public interface VstepFullTestPracticeService {
    
    /**
     * Start a new full test practice session.
     * Creates FullVstepTestHistory with IN_PROGRESS status.
     * Does NOT create section histories - those will be created when user
     * starts each section.
     *
     * @param request Request containing test ID
     * @param userId Authenticated user ID
     * @return Response with full test history ID and basic section information
     */
    StartFullTestPracticeResponse startFullTest(StartFullTestPracticeRequest request, Long userId);
    
    /**
     * Get aggregated results for a completed full test.
     * Collects scores from all section histories linked to this full test.
     *
     * @param fullTestHistoryId Full test history ID
     * @param userId Authenticated user ID
     * @return Aggregated results with overall score and section breakdowns
     */
    FullTestResultResponse getFullTestResult(Long fullTestHistoryId, Long userId);
    
    /**
     * Get current status/progress of a full test.
     * Shows which sections have been completed and which are pending.
     *
     * @param fullTestHistoryId Full test history ID
     * @param userId Authenticated user ID
     * @return Status response with section completion tracking
     */
    FullTestStatusResponse getFullTestStatus(Long fullTestHistoryId, Long userId);
    
    /**
     * Cancel an in-progress full test.
     * Updates full test history status to CANCELLED.
     * Also cancels all associated section histories that are still IN_PROGRESS.
     *
     * @param fullTestHistoryId Full test history ID
     * @param userId Authenticated user ID
     */
    void cancelFullTest(Long fullTestHistoryId, Long userId);
    
    /**
     * Get paginated history of full test attempts for a user.
     *
     * @param userId Authenticated user ID
     * @param page Page number (0-indexed)
     * @param size Page size
     * @return Paginated list of full test history items
     */
    FullTestHistoryResponse getFullTestHistory(Long userId, int page, int size);
}
