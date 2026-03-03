package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Per-skill analysis result from AI.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SkillAnalysis {

    @JsonProperty("skill")
    private String skill;

    @JsonProperty("level")
    private String level;

    @JsonProperty("score")
    private double score;

    @JsonProperty("feedback")
    private String feedback;

    @JsonProperty("tips")
    private List<String> tips;
}
