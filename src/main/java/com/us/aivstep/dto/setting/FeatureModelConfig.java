package com.us.aivstep.dto.setting;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Simple DTO holding the default and fallback model for an AI feature.
 * Model format: "provider@model" (e.g. "groq@llama-3.3-70b-versatile").
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FeatureModelConfig {

    private String defaultModel;
    private String fallbackModel;
}
