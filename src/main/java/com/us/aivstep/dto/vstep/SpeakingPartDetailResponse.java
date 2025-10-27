package com.us.aivstep.dto.vstep;

import com.us.aivstep.entity.VstepSpeakingPart;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for speaking part detail.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Detailed information about a speaking part")
public class SpeakingPartDetailResponse {

    @Schema(description = "Part ID", example = "1")
    private Long id;

    @Schema(description = "Section ID this part belongs to", example = "1")
    private Long sectionId;

    @Schema(description = "Section skill", example = "S")
    private String sectionSkill;

    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Part name")
    private String name;

    @Schema(description = "Speaking task description/prompt")
    private String description;

    @Schema(description = "Audio sample URL for reference")
    private String audioSampleUrl;

    @Schema(description = "Transcript of the sample audio")
    private String transcriptSample;

    @Schema(description = "Topic ID reference", example = "1")
    private Long topicId;

    /**
     * Convert entity to DTO.
     */
    public static SpeakingPartDetailResponse fromEntity(VstepSpeakingPart entity) {
        return SpeakingPartDetailResponse.builder()
                .id(entity.getId())
                .sectionId(entity.getSection().getId())
                .sectionSkill(entity.getSection().getSkill().name())
                .partNumber(entity.getPartNumber() != null ? Integer.parseInt(entity.getPartNumber()) : null)
                .name(entity.getName())
                .description(entity.getDescription())
                .audioSampleUrl(entity.getAudioSampleUrl())
                .transcriptSample(entity.getTranscriptSample())
                .topicId(entity.getTopicId())
                .build();
    }
}
