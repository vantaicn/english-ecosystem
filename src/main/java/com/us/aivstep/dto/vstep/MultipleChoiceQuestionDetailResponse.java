package com.us.aivstep.dto.vstep;

import com.us.aivstep.entity.MultipleChoiceQuestion;
import com.us.aivstep.enums.vstep.EMcqAnswer;
import com.us.aivstep.enums.vstep.EMcqType;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for multiple choice question detail.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Detailed information about a multiple choice question")
public class MultipleChoiceQuestionDetailResponse {

    @Schema(description = "Question ID", example = "1")
    private Long id;

    @Schema(description = "Part ID this question belongs to", example = "1")
    private Long partId;

    @Schema(description = "Question type (L or R)", example = "L")
    private EMcqType type;

    @Schema(description = "The question text")
    private String question;

    @Schema(description = "Option A text")
    private String optionA;

    @Schema(description = "Option B text")
    private String optionB;

    @Schema(description = "Option C text")
    private String optionC;

    @Schema(description = "Option D text")
    private String optionD;

    @Schema(description = "Correct answer (A, B, C, or D)")
    private EMcqAnswer correctAnswer;

    @Schema(description = "Explanation for the answer")
    private String explanation;

    @Schema(description = "Order/sequence number of the question")
    private Integer questionNumber;

    @Schema(description = "Related topic ID")
    private Long topicId;

    /**
     * Convert entity to DTO.
     */
    public static MultipleChoiceQuestionDetailResponse fromEntity(MultipleChoiceQuestion entity) {
        return MultipleChoiceQuestionDetailResponse.builder()
                .id(entity.getId())
                .partId(entity.getPartId())
                .type(entity.getType())
                .question(entity.getQuestion())
                .optionA(entity.getOptionA())
                .optionB(entity.getOptionB())
                .optionC(entity.getOptionC())
                .optionD(entity.getOptionD())
                .correctAnswer(entity.getCorrectAnswer())
                .explanation(entity.getExplanation())
                .questionNumber(entity.getQuestionNumber())
                .topicId(entity.getTopicId())
                .build();
    }
}
