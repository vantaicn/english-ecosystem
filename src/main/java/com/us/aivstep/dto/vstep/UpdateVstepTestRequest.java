package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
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
@Schema(description = "Request body for updating a VSTEP test")
public class UpdateVstepTestRequest {
    
    @Size(max = 255, message = "Test name must not exceed 255 characters")
    @Schema(description = "New name for the test", example = "VSTEP B2 Mock Test - Updated")
    private String name;
}
