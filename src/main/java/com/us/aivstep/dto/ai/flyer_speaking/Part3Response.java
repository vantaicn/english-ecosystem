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
public class Part3Response {
    private String part;
    
    private String cohesion;
    
    private List<String> vocabulary;
    
    @JsonProperty("narrative_flow")
    private String narrativeFlow;
    
    @JsonProperty("pictures_covered")
    private String picturesCovered;
    
    @JsonProperty("grammar_feedback")
    private String grammarFeedback;
    
    private Double score;
    
    private String provider;
    private String model;
    
    @JsonProperty("tokens_used")
    private Integer tokensUsed;
}
