package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for creating a new speaking part.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for creating a speaking part")
public class CreateSpeakingPartRequest {

    @NotNull(message = "Section ID is required")
    @Schema(description = "ID of the VSTEP section this part belongs to", example = "1")
    private Long sectionId;

    @NotNull(message = "Part number is required")
    @Min(value = 1, message = "Part number must be at least 1")
    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Part name", example = "Self-introduction")
    private String name;

    @Schema(description = "Speaking task description/prompt", example = "Talk about...")
    private String description;

    @Schema(description = "Audio sample URL for reference", example = "audio/sample.mp3")
    private String audioSampleUrl;

    @Schema(description = "Transcript of the sample audio", example = "Sample response...")
    private String transcriptSample;

    @NotNull(message = "Topic ID is required")
    @Schema(description = "Topic ID reference", example = "1")
    private Long topicId;
}
