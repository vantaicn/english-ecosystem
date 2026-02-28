package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating a VSTEP Writing section with full data (parts with tasks and sample answers).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for updating a VSTEP Writing section with parts")
public class UpdateWritingSectionRequest {

    @Size(max = 255, message = "Section name must not exceed 255 characters")
    @Schema(description = "Name of the section", example = "Writing - Test 5")
    private String name;

    @NotNull(message = "Duration is required")
    @Min(value = 1, message = "Duration must be at least 1 minute")
    @JsonProperty("duration_minutes")
    @Schema(description = "Duration of the section in minutes", example = "60")
    private Integer durationMinutes;

    @JsonProperty("test_id")
    @Schema(description = "Optional test ID to attach this section to")
    private Long testId;

    @NotEmpty(message = "At least one part is required")
    @Valid
    @Schema(description = "List of writing parts (typically 2 parts)")
    private List<WritingPartUpdateRequest> parts;

    // ==================== Inner Class ====================

    /**
     * DTO for a single writing part.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "A writing part with task description and sample answer")
    public static class WritingPartUpdateRequest {

        @NotBlank(message = "Part number is required")
        @JsonProperty("part_number")
        @Schema(description = "Part number (e.g. '1', '2')", example = "1")
        private String partNumber;

        @NotBlank(message = "Topic name is required")
        @JsonProperty("topic_name")
        @Schema(description = "Topic name for the writing task", example = "Cancel a meeting with a friend")
        private String topicName;

        @NotBlank(message = "Description is required")
        @Schema(description = "The writing task description/prompt")
        private String description;

        @Schema(description = "Sample answer for the writing task")
        private String sample;
    }
}
