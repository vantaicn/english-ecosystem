package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.math.BigDecimal;
import lombok.Data;

@Data
public class SubmitPronunciationExerciseResponse {
    
    private BigDecimal score;
    
    private String review;
    
    @JsonProperty("correct_answer")
    private String correctAnswer;
}

