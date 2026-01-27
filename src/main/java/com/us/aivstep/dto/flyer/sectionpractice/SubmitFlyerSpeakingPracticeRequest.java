package com.us.aivstep.dto.flyer.sectionpractice;

import io.swagger.v3.oas.annotations.media.Schema;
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
 * Request to submit Flyer Speaking practice answers.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Speaking practice submission request")
public class SubmitFlyerSpeakingPracticeRequest {
    
    @NotNull(message = "Submit time is required")
    @Schema(description = "Time when practice was submitted", example = "2026-01-28T10:30:00")
    private LocalDateTime submitTime;
    
    @NotEmpty(message = "At least one part answer is required")
    @Valid
    @Schema(description = "Answers for each speaking part")
    private List<SpeakingPartAnswer> partAnswers;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Answers for a single speaking part")
    public static class SpeakingPartAnswer {
        
        @NotNull(message = "Part number is required")
        @Schema(description = "Part number", example = "1")
        private String partNumber;
        
        @NotNull(message = "Part ID is required")
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @Schema(description = "Question ID for this answer", example = "79")
        private Long questionId;
        
        @Schema(description = "Free text response (optional, mainly for text-based answers)")
        private String freeTextAnswer;
        
        @Schema(description = "Base64 encoded audio data (with data URI prefix)", 
                example = "data:audio/mp3;base64,//uQx...")
        private String audioBase64;
        
        @Schema(description = "Audio MIME type", example = "audio/mp3")
        private String audioMimeType;
    }
}
