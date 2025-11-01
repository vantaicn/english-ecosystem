package com.us.aivstep.dto.vstep.practice;

import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for part result in submit response.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PartResultResponse {
    
    private Long partAnswerId;
    
    private Integer partNumber;
    
    private BigDecimal score;
    
    private Integer correctAnswers;
    
    private Integer totalQuestions;
}
