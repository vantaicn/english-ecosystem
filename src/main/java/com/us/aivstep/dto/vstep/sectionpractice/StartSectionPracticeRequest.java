package com.us.aivstep.dto.vstep.sectionpractice;

import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request to start a section practice session.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartSectionPracticeRequest {
    
    @NotNull(message = "Section ID is required")
    private Long sectionId;
    
    /**
     * Optional: specific part numbers to practice.
     * If null/empty, all parts will be included.
     */
    private List<Integer> partNumbers;
}
