package com.us.aivstep.dto.setting;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * DTO for updating an AI feature's model configuration.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AiFeatureConfigRequest {

    @NotBlank(message = "featureName must not be blank")
    private String featureName;

    @NotBlank(message = "defaultModel must not be blank")
    private String defaultModel;

    @NotBlank(message = "fallbackModel must not be blank")
    private String fallbackModel;
}
