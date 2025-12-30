package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for writing assessment request to AI service.
 * Supports partial submission - either task_1, task_2, or both.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WritingAssessmentRequest {
    
    @JsonProperty("provider")
    private String provider;
    
    @JsonProperty("task_1")
    private TaskRequest task1;
    
    @JsonProperty("task_2")
    private TaskRequest task2;
    
    @JsonProperty("temperature")
    private Double temperature;
}
