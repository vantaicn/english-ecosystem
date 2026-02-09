package com.us.aivstep.dto.flyer.sectionpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request to submit Flyer section practice answers.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SubmitFlyerSectionPracticeRequest {
    
    @NotNull(message = "Submit time is required")
    @JsonProperty("submit_time")
    private LocalDateTime submitTime;
    
    @NotEmpty(message = "At least one part answer is required")
    @Valid
    @JsonProperty("part_answers")
    private List<PartAnswerRequest> partAnswers;
    
    /**
     * Request for submitting answers for a single part.
     * Supports different answer types for Flyer Listening:
     * - Part 1, 3, 5: matchingAnswers (select from pool)
     * - Part 2: textAnswers (fill in the blank)
     * - Part 4: mcqAnswers (multiple choice)
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartAnswerRequest {
        
        @NotNull(message = "Part number is required")
        @JsonProperty("part_number")
        private String partNumber;
        
        @NotNull(message = "Part ID is required")
        @JsonProperty("part_id")
        private Long partId;
        
        /**
         * For Part 4 (MCQ) - pure multiple choice questions.
         * Format: {"questionId": "answerId", ...}
         */
        @JsonProperty("mcq_answers")
        private Map<String, String> mcqAnswers;
        
        /**
         * For Part 1, 3, 5 (Matching) - select answer from part-level pool.
         * Format: {"questionId": "answerId", ...}
         * Each questionId maps to a selected answerId from partAnswerChoices.
         */
        @JsonProperty("matching_answers")
        private Map<String, String> matchingAnswers;
        
        /**
         * For Part 2 (Fill blank) - text answers.
         * Format: {"questionId": "userTextAnswer", ...}
         */
        @JsonProperty("text_answers")
        private Map<String, String> textAnswers;
        
        /**
         * For Speaking only - Free text response.
         */
        @JsonProperty("free_text_answer")
        private String freeTextAnswer;
        
        /**
         * For Speaking only - Base64 encoded audio data.
         */
        @JsonProperty("audio_base64")
        private String audioBase64;
        
        /**
         * For Speaking only - Audio MIME type.
         */
        @JsonProperty("audio_mime_type")
        private String audioMimeType;
    }
}
