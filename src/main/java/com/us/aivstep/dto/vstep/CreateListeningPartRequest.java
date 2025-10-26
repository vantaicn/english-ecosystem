package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for creating a new listening part.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for creating a listening part")
public class CreateListeningPartRequest {

    @NotNull(message = "Section ID is required")
    @Schema(description = "ID of the VSTEP section this part belongs to", example = "1")
    private Long sectionId;

    @NotNull(message = "Part number is required")
    @Min(value = 1, message = "Part number must be at least 1")
    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Audio file path/URL for this listening part", example = "/audios/listening/part1.mp3")
    private String audio;

    @Schema(description = "Transcript of the audio", example = "Hello, welcome to the test...")
    private String transcript;

    @Schema(description = "Topics covered in this part (comma-separated)", example = "daily conversation, booking")
    private String topics;
}
