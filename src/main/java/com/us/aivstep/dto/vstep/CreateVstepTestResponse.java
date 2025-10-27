package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for response after creating a VSTEP test.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateVstepTestResponse {
    
    private Long id;
    
    private String name;
    
    @JsonProperty("sections_count")
    private Integer sectionsCount;
}
