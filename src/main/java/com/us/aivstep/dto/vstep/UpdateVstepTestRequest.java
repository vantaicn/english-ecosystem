package com.us.aivstep.dto.vstep;

import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating a VSTEP test.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UpdateVstepTestRequest {
    
    @Size(max = 255, message = "Test name must not exceed 255 characters")
    private String name;
    
    // Only allow updating basic info, not sections
    // To modify sections, use separate section endpoints
}
