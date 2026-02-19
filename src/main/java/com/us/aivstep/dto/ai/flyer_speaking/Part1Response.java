package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Part1Response {
    private String part;
    
    @JsonProperty("detected_differences")
    private List<DifferenceItem> detectedDifferences;
    
    @JsonProperty("grammar_feedback")
    private String grammarFeedback;
    
    @JsonProperty("pronunciation_feedback")
    private String pronunciationFeedback;
    
    private Double score;
    
    private String provider;
    private String model;
    
    @JsonProperty("tokens_used")
    private Integer tokensUsed;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class DifferenceItem {
        private String point;
        private String status;
        
        @JsonProperty("student_said")
        private String studentSaid;
    }
}
