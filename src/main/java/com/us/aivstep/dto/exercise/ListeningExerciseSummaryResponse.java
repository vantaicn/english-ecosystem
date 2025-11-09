package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ListeningExerciseSummaryResponse {
    
    @JsonProperty("topic_id")
    private Long topicId;
    
    @JsonProperty("total_exercises")
    private Integer totalExercises;
    
    @JsonProperty("correct_count")
    private Integer correctCount;
    
    @JsonProperty("incorrect_count")
    private Integer incorrectCount;
}

