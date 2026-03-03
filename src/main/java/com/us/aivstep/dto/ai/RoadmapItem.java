package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * A single item in the personalized learning roadmap.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RoadmapItem {

    @JsonProperty("week")
    private int week;

    @JsonProperty("focus")
    private String focus;

    @JsonProperty("goal")
    private String goal;

    @JsonProperty("activities")
    private List<String> activities;
}
