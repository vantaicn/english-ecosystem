package com.us.aivstep.dto.setting;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * DTO for AI feature configuration response.
 * Includes available models computed from tags.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AiFeatureConfigResponse {

    private String featureName;
    private List<String> modelTag;
    private String defaultModel;
    private String fallbackModel;
    private List<String> availableModels;
}
