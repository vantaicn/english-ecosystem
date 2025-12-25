package com.us.aivstep.dto.vstep.practice;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section summary in practice start response.
 * Now includes full part details with questions for "All-in-One Start" approach.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PracticeSectionSummary {
    
    private Long sectionId;
    
    private Long sectionHistoryId;  // NEW - needed for submit
    
    private String skill;
    
    private String name;
    
    private Integer durationMinutes;
    
    private List<PracticePartDetail> parts;  // NEW - full part details with questions
}
