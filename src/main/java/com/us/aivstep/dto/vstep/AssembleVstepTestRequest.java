package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for assembling a full VSTEP test from 4 existing sections (L, R, W, S).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for assembling a full VSTEP test from existing sections")
public class AssembleVstepTestRequest {

    @NotBlank(message = "Test name is required")
    @Schema(description = "Name of the full test", example = "VSTEP Mock Test 13")
    private String name;

    @NotNull(message = "Listening section ID is required")
    @JsonProperty("listening_section_id")
    @Schema(description = "ID of the Listening section to include")
    private Long listeningSectionId;

    @NotNull(message = "Reading section ID is required")
    @JsonProperty("reading_section_id")
    @Schema(description = "ID of the Reading section to include")
    private Long readingSectionId;

    @NotNull(message = "Writing section ID is required")
    @JsonProperty("writing_section_id")
    @Schema(description = "ID of the Writing section to include")
    private Long writingSectionId;

    @NotNull(message = "Speaking section ID is required")
    @JsonProperty("speaking_section_id")
    @Schema(description = "ID of the Speaking section to include")
    private Long speakingSectionId;
}
