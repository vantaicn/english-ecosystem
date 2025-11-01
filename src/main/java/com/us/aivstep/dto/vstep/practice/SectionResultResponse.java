package com.us.aivstep.dto.vstep.practice;

import java.math.BigDecimal;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section result in submit response.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SectionResultResponse {
    
    private Long sectionHistoryId;
    
    private Long sectionId;
    
    private String skill;
    
    private BigDecimal score;
    
    private Integer totalQuestions;
    
    private Integer correctAnswers;
    
    private String status;
    
    private List<PartResultResponse> parts;
}
