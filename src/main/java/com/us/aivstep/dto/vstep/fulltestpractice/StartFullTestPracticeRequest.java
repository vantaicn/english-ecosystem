package com.us.aivstep.dto.vstep.fulltestpractice;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for starting a full VSTEP test practice session.
 * This only creates the FullVstepTestHistory, not the individual section histories.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartFullTestPracticeRequest {
    
    @NotNull(message = "Test ID is required")
    private Long testId;
}
