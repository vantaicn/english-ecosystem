package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class PronunciationExerciseSummaryResponse {
    
    @JsonProperty("pronunciation_id")
    private Long pronunciationId;
    
    @JsonProperty("total_exercises")
    private Integer totalExercises;
    
    @JsonProperty("completed_count")
    private Integer completedCount;
}

