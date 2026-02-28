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
 * DTO for updating a VSTEP Speaking section with full data (parts with topics and sample transcripts).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for updating a VSTEP Speaking section with parts")
public class UpdateSpeakingSectionRequest {

    @Size(max = 255, message = "Section name must not exceed 255 characters")
    @Schema(description = "Name of the section", example = "Speaking - Test 5")
    private String name;

    @NotNull(message = "Duration is required")
    @Min(value = 1, message = "Duration must be at least 1 minute")
    @JsonProperty("duration_minutes")
    @Schema(description = "Duration of the section in minutes", example = "15")
    private Integer durationMinutes;

    @JsonProperty("test_id")
    @Schema(description = "Optional test ID to attach this section to")
    private Long testId;

    @NotEmpty(message = "At least one part is required")
    @Valid
    @Schema(description = "List of speaking parts (typically 3 parts)")
    private List<SpeakingPartUpdateRequest> parts;

    // ==================== Inner Class ====================

    /**
     * DTO for a single speaking part.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "A speaking part with task description and sample transcript")
    public static class SpeakingPartUpdateRequest {

        @NotBlank(message = "Part number is required")
        @JsonProperty("part_number")
        @Schema(description = "Part number (e.g. '1', '2', '3')", example = "1")
        private String partNumber;

        @NotBlank(message = "Part name is required")
        @Schema(description = "Name of the speaking part", example = "Social Interaction")
        private String name;

        @NotBlank(message = "Topic name is required")
        @JsonProperty("topic_name")
        @Schema(description = "Topic name for the speaking task", example = "Games, Sports, and Keeping Fit")
        private String topicName;

        @NotBlank(message = "Description is required")
        @Schema(description = "The speaking task description/prompt")
        private String description;

        @JsonProperty("keep_old_audio")
        @Schema(description = "Flag to indicate if the old audio file should be kept", example = "true")
        private boolean keepOldAudio;

        @JsonProperty("existing_audio_url")
        @Schema(description = "The existing audio URL. Used if keep_old_audio is true.", example = "/uploads/audios/...")
        private String existingAudioUrl;

        @JsonProperty("transcript_sample")
        @Schema(description = "Sample transcript/answer for the speaking task")
        private String transcriptSample;
    }
}
