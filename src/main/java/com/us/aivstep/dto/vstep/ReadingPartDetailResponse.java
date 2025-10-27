package com.us.aivstep.dto.vstep;

import com.us.aivstep.entity.VstepReadingPart;
import io.swagger.v3.oas.annotations.media.Schema;
import java.util.List;
import java.util.stream.Collectors;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for reading part detail.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Detailed information about a reading part")
public class ReadingPartDetailResponse {

    @Schema(description = "Part ID", example = "1")
    private Long id;

    @Schema(description = "Section ID this part belongs to", example = "1")
    private Long sectionId;

    @Schema(description = "Section skill", example = "R")
    private String sectionSkill;

    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Reading passage text")
    private String passage;

    @Schema(description = "Topic of the reading passage", example = "Technology, History")
    private String topic;

    @Schema(description = "Number of questions in this part", example = "10")
    private Integer questionCount;

    @Schema(description = "List of multiple choice questions")
    private List<MultipleChoiceQuestionDetailResponse> questions;

    /**
     * Convert entity to DTO.
     */
    public static ReadingPartDetailResponse fromEntity(VstepReadingPart entity) {
        // Convert questions to DTOs
        List<MultipleChoiceQuestionDetailResponse> questionDtos = null;
        if (entity.getQuestions() != null && !entity.getQuestions().isEmpty()) {
            questionDtos = entity.getQuestions().stream()
                    .map(MultipleChoiceQuestionDetailResponse::fromEntity)
                    .collect(Collectors.toList());
        }
        
        return ReadingPartDetailResponse.builder()
                .id(entity.getId())
                .sectionId(entity.getSection().getId())
                .sectionSkill(entity.getSection().getSkill().name())
                .partNumber(entity.getPartNumber() != null ? Integer.parseInt(entity.getPartNumber()) : null)
                .passage(entity.getPassage())
                .topic(entity.getTopic())
                .questionCount(entity.getQuestions() != null ? entity.getQuestions().size() : 0)
                .questions(questionDtos)
                .build();
    }
}
