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

    @Schema(description = "ID of the new Listening Section to assemble", example = "10")
    private Long listeningSectionId;
    
    @Schema(description = "ID of the new Reading Section to assemble", example = "11")
    private Long readingSectionId;
    
    @Schema(description = "ID of the new Writing Section to assemble", example = "12")
    private Long writingSectionId;
    
    @Schema(description = "ID of the new Speaking Section to assemble", example = "13")
    private Long speakingSectionId;
}
