package com.us.aivstep.dto.vstep;

import com.us.aivstep.enums.vstep.EMcqAnswer;
import com.us.aivstep.enums.vstep.EMcqType;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for creating a new multiple choice question.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for creating a multiple choice question")
public class CreateMultipleChoiceQuestionRequest {

    @NotNull(message = "Part ID is required")
    @Schema(description = "ID of the part this question belongs to", example = "1")
    private Long partId;

    @NotNull(message = "Question type is required")
    @Schema(description = "Type of question (L for Listening, R for Reading)", example = "L")
    private EMcqType type;

    @NotBlank(message = "Question text is required")
    @Schema(description = "The question text", example = "What is the main idea of the passage?")
    private String question;

    @NotBlank(message = "Option A is required")
    @Schema(description = "Option A text", example = "First option")
    private String optionA;

    @NotBlank(message = "Option B is required")
    @Schema(description = "Option B text", example = "Second option")
    private String optionB;

    @NotBlank(message = "Option C is required")
    @Schema(description = "Option C text", example = "Third option")
    private String optionC;

    @NotBlank(message = "Option D is required")
    @Schema(description = "Option D text", example = "Fourth option")
    private String optionD;

    @NotNull(message = "Correct answer is required")
    @Schema(description = "Correct answer (A, B, C, or D)", example = "A")
    private EMcqAnswer correctAnswer;

    @Schema(description = "Explanation for the answer", example = "The passage states that...")
    private String explanation;

    @NotNull(message = "Question number is required")
    @Schema(description = "Order/sequence number of the question", example = "1")
    private Integer questionNumber;

    @Schema(description = "Related topic ID", example = "1")
    private Long topicId;
}
