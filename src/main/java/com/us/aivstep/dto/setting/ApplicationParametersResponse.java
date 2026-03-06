package com.us.aivstep.dto.setting;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ApplicationParametersResponse {
    @JsonProperty("post_passing_threshold")
    private Double postPassingThreshold;

    @JsonProperty("init_token")
    private Integer initToken;
}
