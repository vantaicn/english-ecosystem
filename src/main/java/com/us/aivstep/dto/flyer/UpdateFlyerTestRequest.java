package com.us.aivstep.dto.flyer;

import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating a Flyer test.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UpdateFlyerTestRequest {
    
    @Size(max = 255, message = "Test name must not exceed 255 characters")
    private String name;
}
