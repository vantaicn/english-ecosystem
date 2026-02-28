package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EMcqAnswer;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating a VSTEP Reading section with full data
 * (parts with passages and multiple choice questions).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request body for updating a VSTEP Reading section with parts and questions")
public class UpdateReadingSectionRequest {

    @Size(max = 255, message = "Section name must not exceed 255 characters")
    @Schema(description = "Name of the section", example = "Reading - Test 5")
    private String name;

    @NotNull(message = "Duration is required")
    @Min(value = 1, message = "Duration must be at least 1 minute")
    @JsonProperty("duration_minutes")
    @Schema(description = "Duration of the section in minutes", example = "60")
    private Integer durationMinutes;

    @JsonProperty("test_id")
    @Schema(description = "Optional test ID to attach this section to", example = "1")
    private Long testId;

    @NotEmpty(message = "At least one part is required")
    @Valid
    @Schema(description = "List of reading parts (typically 4 parts)")
    private List<ReadingPartUpdateRequest> parts;

    // ==================== Inner Classes ====================

    /**
     * DTO for a single reading part within the section.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "A reading part with a passage and questions")
    public static class ReadingPartUpdateRequest {

        @NotBlank(message = "Part number is required")
        @JsonProperty("part_number")
        @Schema(description = "Part number (e.g. '1', '2', '3', '4')", example = "1")
        private String partNumber;

        @NotBlank(message = "Topic is required")
        @Schema(description = "Topic/title of the passage", example = "Smoking Dangers in China")
        private String topic;

        @NotBlank(message = "Passage is required")
        @Schema(description = "Full reading passage text")
        private String passage;

        @NotEmpty(message = "At least one question is required per part")
        @Valid
        @Schema(description = "List of multiple choice questions for this part")
        private List<QuestionUpdateRequest> questions;
    }

    /**
     * DTO for a multiple choice question.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "A multiple choice question for a reading part")
    public static class QuestionUpdateRequest {

        @NotBlank(message = "Question text is required")
        @Schema(description = "The question text", example = "What is the main idea of the passage?")
        private String question;

        @NotBlank(message = "Option A is required")
        @JsonProperty("option_a")
        @Schema(description = "Option A")
        private String optionA;

        @NotBlank(message = "Option B is required")
        @JsonProperty("option_b")
        @Schema(description = "Option B")
        private String optionB;

        @NotBlank(message = "Option C is required")
        @JsonProperty("option_c")
        @Schema(description = "Option C")
        private String optionC;

        @NotBlank(message = "Option D is required")
        @JsonProperty("option_d")
        @Schema(description = "Option D")
        private String optionD;

        @NotNull(message = "Correct answer is required")
        @JsonProperty("correct_answer")
        @Schema(description = "The correct answer (A, B, C, or D)", example = "B")
        private EMcqAnswer correctAnswer;

        @Schema(description = "Explanation of the correct answer")
        private String explanation;

        @NotNull(message = "Question number is required")
        @JsonProperty("question_number")
        @Schema(description = "Sequential question number within the section", example = "1")
        private Integer questionNumber;
    }
}
