package com.us.aivstep.dto.vstep;

import com.us.aivstep.entity.VstepWritingPart;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for writing part detail.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Detailed information about a writing part")
public class WritingPartDetailResponse {

    @Schema(description = "Part ID", example = "1")
    private Long id;

    @Schema(description = "Section ID this part belongs to", example = "1")
    private Long sectionId;

    @Schema(description = "Section skill", example = "W")
    private String sectionSkill;

    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Writing task description/prompt")
    private String description;

    @Schema(description = "Sample answer for reference")
    private String sample;

    @Schema(description = "Topic ID reference", example = "1")
    private Long topicId;

    /**
     * Convert entity to DTO.
     */
    public static WritingPartDetailResponse fromEntity(VstepWritingPart entity) {
        return WritingPartDetailResponse.builder()
                .id(entity.getId())
                .sectionId(entity.getSection().getId())
                .sectionSkill(entity.getSection().getSkill().name())
                .partNumber(entity.getPartNumber() != null ? Integer.parseInt(entity.getPartNumber()) : null)
                .description(entity.getDescription())
                .sample(entity.getSample())
                .topicId(entity.getTopicId())
                .build();
    }
}
