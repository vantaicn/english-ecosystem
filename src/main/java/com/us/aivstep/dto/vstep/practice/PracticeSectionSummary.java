package com.us.aivstep.dto.vstep.practice;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section summary in practice start response.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PracticeSectionSummary {
    
    private Long sectionId;
    
    private String skill;
    
    private String name;
    
    private Integer durationMinutes;
    
    private Integer totalParts;
    
    private java.util.List<Integer> selectedParts;
    
    private Integer totalQuestions;
}
