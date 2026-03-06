package com.us.aivstep.dto.feature;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Response DTO for plus feature information.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PlusFeatureResponse {

    private String code;
    private String name;
    private String description;
    private Integer tokenDemand;
    private Boolean isActive;
}
