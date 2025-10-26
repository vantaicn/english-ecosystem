package com.us.aivstep.dto.vstep;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for creating a new VSTEP test.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateVstepTestRequest {
    
    @NotBlank(message = "Test name is required")
    @Size(max = 255, message = "Test name must not exceed 255 characters")
    private String name;
    
    @NotEmpty(message = "At least one section is required")
    @Valid
    private List<VstepSectionRequest> sections;
}
