package com.us.aivstep.dto.vstep;

import com.us.aivstep.enums.vstep.EMcqAnswer;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for updating a multiple choice question.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for updating a multiple choice question")
public class UpdateMultipleChoiceQuestionRequest {

    @Schema(description = "The question text", example = "What is the main idea of the passage?")
    private String question;

    @Schema(description = "Option A text", example = "First option")
    private String optionA;

    @Schema(description = "Option B text", example = "Second option")
    private String optionB;

    @Schema(description = "Option C text", example = "Third option")
    private String optionC;

    @Schema(description = "Option D text", example = "Fourth option")
    private String optionD;

    @Schema(description = "Correct answer (A, B, C, or D)", example = "A")
    private EMcqAnswer correctAnswer;

    @Schema(description = "Explanation for the answer", example = "The passage states that...")
    private String explanation;

    @Schema(description = "Order/sequence number of the question", example = "1")
    private Integer questionNumber;

    @Schema(description = "Related topic ID", example = "1")
    private Long topicId;
}
