package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FinalReportResponse {
    @JsonProperty("student_name")
    private String studentName;
    
    @JsonProperty("part_scores")
    private java.util.List<PartScoreSummary> partScores;
    
    @JsonProperty("total_score")
    private Double totalScore;
    
    private Integer shields;
    
    private java.util.List<String> strengths;
    
    @JsonProperty("areas_to_improve")
    private java.util.List<String> areasToImprove;
    
    @JsonProperty("detailed_feedback")
    private String detailedFeedback;
    
    private String provider;
    private String model;
    
    @JsonProperty("tokens_used")
    private Integer tokensUsed;
}
