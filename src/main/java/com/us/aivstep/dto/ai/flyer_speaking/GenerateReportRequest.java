package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GenerateReportRequest {
    @JsonProperty("student_name")
    private String studentName;

    @JsonProperty("part1_result")
    private Part1Response part1Result;

    @JsonProperty("part2_result")
    private Part2Response part2Result;

    @JsonProperty("part3_result")
    private Part3Response part3Result;

    @JsonProperty("part4_result")
    private Part4Response part4Result;
    
    private String provider;
    private Double temperature;
}
