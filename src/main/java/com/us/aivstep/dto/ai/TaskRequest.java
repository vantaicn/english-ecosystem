package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for individual writing task request to AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TaskRequest {
    
    @JsonProperty("student_response")
    private String studentResponse;
    
    @JsonProperty("topic")
    private String topic;
}
