package com.us.aivstep.dto.vstep.sectionpractice;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request to submit section practice answers.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SubmitSectionPracticeRequest {
    
    @NotNull(message = "Submit time is required")
    private LocalDateTime submitTime;
    
    @NotEmpty(message = "At least one part answer is required")
    @Valid
    private List<PartAnswerRequest> partAnswers;
    
    /**
     * Request for submitting answers for a single part.
     * Supports both MCQ (Listening/Reading) and Free Text (Writing/Speaking).
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartAnswerRequest {
        
        @NotNull(message = "Part number is required")
        private Integer partNumber;
        
        @NotNull(message = "Part ID is required")
        private Long partId;
        
        /**
         * For Listening/Reading (Multiple Choice Questions).
         * Format: {"questionId": "A", "questionId": "B", ...}
         * Key: Question ID (as string)
         * Value: User's answer (A, B, C, or D)
         */
        private java.util.Map<String, String> mcqAnswers;
        
        /**
         * For Writing/Speaking (Free Text).
         * Contains the full text response from the user.
         */
        private String freeTextAnswer;
        
        /**
         * For Speaking only - Base64 encoded audio data.
         * Example: "data:audio/mp3;base64,..."
         */
        private String audioBase64;
        
        /**
         * For Speaking only - Audio MIME type.
         * Example: "audio/mp3", "audio/wav"
         */
        private String audioMimeType;
    }
}
