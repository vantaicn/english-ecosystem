package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for updating a writing part.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for updating a writing part")
public class UpdateWritingPartRequest {

    @Min(value = 1, message = "Part number must be at least 1")
    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Writing task description/prompt", example = "Write an essay about...")
    private String description;

    @Schema(description = "Sample answer for reference", example = "Sample essay...")
    private String sample;

    @Schema(description = "Topic ID reference", example = "1")
    private Long topicId;
}
