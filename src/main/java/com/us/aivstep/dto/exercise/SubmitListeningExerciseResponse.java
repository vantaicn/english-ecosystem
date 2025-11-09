package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class SubmitListeningExerciseResponse {
    
    @JsonProperty("is_correct")
    private Boolean isCorrect;
    
    @JsonProperty("correct_answer")
    private String correctAnswer;
    
    private String transcript;
}

