package com.us.aivstep.dto.flyer.fulltestpractice;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request to start a Flyer full test practice session.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartFlyerFullTestPracticeRequest {
    
    @NotNull(message = "Test ID is required")
    private Long testId;
}
