package com.us.aivstep.dto.vstep;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for creating a new reading part.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for creating a reading part")
public class CreateReadingPartRequest {

    @NotNull(message = "Section ID is required")
    @Schema(description = "ID of the VSTEP section this part belongs to", example = "1")
    private Long sectionId;

    @NotNull(message = "Part number is required")
    @Min(value = 1, message = "Part number must be at least 1")
    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Reading passage text", example = "The history of technology...")
    private String passage;

    @Schema(description = "Topic of the reading passage", example = "Technology, History")
    private String topic;
}
