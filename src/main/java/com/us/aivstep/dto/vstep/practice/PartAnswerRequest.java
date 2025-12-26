package com.us.aivstep.dto.vstep.practice;

import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for part answers in submit request.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PartAnswerRequest {
    
    private Long partId;  // NEW - to identify which part
    
    private Integer partNumber;
    
    private Map<Integer, String> mcqAnswers;  // For multiple choice: questionNumber -> answer
    
    private String freeTextAnswer;  // For writing/speaking: free text
}
