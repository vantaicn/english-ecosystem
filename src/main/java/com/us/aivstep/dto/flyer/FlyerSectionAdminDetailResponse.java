package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Detailed section response for Admin including questions, answer choices, and correct answers.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionAdminDetailResponse {

    @JsonProperty("section_id")
    private Long sectionId;

    @JsonProperty("section_name")
    private String sectionName;

    private EFlyerSkill skill;

    @JsonProperty("duration_minutes")
    private Integer durationMinutes;

    private List<PartDetail> parts;

    /**
     * Summary of a part including all questions.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartDetail {
        @JsonProperty("part_number")
        private String partNumber;

        @JsonProperty("part_id")
        private Long partId;

        @JsonProperty("question_count")
        private Integer questionCount;

        // For Listening/Speaking parts
        @JsonProperty("audio_url")
        private String audioUrl;

        // For Reading/Writing parts
        private String content;

        // For parts with images
        @JsonProperty("image_url")
        private String imageUrl;

        // Questions for this part
        private List<QuestionAdminDetail> questions;

        // Answer choices at part level (for Part 1, 3, 5 matching type)
        @JsonProperty("part_answer_choices")
        private List<AnswerChoiceAdmin> partAnswerChoices;
    }

    /**
     * Question details for Flyer questions including correct answers and explanation.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionAdminDetail {
        @JsonProperty("question_id")
        private Long questionId;

        @JsonProperty("question_number")
        private Integer questionNumber;

        @JsonProperty("question_text")
        private String questionText;

        @JsonProperty("image_url")
        private String imageUrl;

        private String explanation;

        // Available answer choices (with marking correct ones)
        @JsonProperty("answer_choices")
        private List<AnswerChoiceAdmin> answerChoices;
    }

    /**
     * Answer choice for a question, tracking if it is correct.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class AnswerChoiceAdmin {
        @JsonProperty("answer_id")
        private Long answerId;

        private String content;

        @JsonProperty("image_url")
        private String imageUrl;

        @JsonProperty("is_correct")
        private Boolean isCorrect;
    }
}
