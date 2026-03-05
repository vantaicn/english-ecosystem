package com.us.aivstep.dto.setting;

import jakarta.validation.constraints.NotNull;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * DTO for updating available AI models grouped by provider.
 * Structure: { "gemini": { "gemini-2.5-flash": "true" }, "groq": { ... } }
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AiModelsRequest {

    @NotNull(message = "models must not be null")
    private Map<String, Map<String, String>> models;
}
