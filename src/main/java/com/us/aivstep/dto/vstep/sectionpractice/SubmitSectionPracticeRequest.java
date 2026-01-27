package com.us.aivstep.dto.vstep.sectionpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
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
 * Request to submit section practice answers.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request for submitting section practice answers")
public class SubmitSectionPracticeRequest {
    
    @NotNull(message = "Submit time is required")
    @JsonProperty("submit_time")
    @Schema(description = "Time when the practice was submitted", example = "2026-01-27T10:30:00")
    private LocalDateTime submitTime;
    
    @NotEmpty(message = "At least one part answer is required")
    @Valid
    @JsonProperty("part_answers")
    @Schema(description = "List of answers for each part")
    private List<PartAnswerRequest> partAnswers;
    
    /**
     * Request for submitting answers for a single part.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Part answer for section practice submission")
    public static class PartAnswerRequest {
        
        @NotNull(message = "Part number is required")
        @JsonProperty("part_number")
        @Schema(description = "Part number", example = "1")
        private Integer partNumber;
        
        @NotNull(message = "Part ID is required")
        @JsonProperty("part_id")
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @JsonProperty("mcq_answers")
        @Schema(description = "MCQ answers: {questionId: answer}", example = "{\"1\": \"A\", \"2\": \"B\", \"3\": \"C\"}")
        private java.util.Map<String, String> mcqAnswers;
        
        @JsonProperty("free_text_answer")
        @Schema(description = "Free text answer for Writing/Speaking", example = "This is my essay...")
        private String freeTextAnswer;
        
        @JsonProperty("audio_base64")
        @Schema(description = "Base64 encoded audio for Speaking", example = "data:audio/mp3;base64,...")
        private String audioBase64;
        
        @JsonProperty("audio_mime_type")
        @Schema(description = "Audio MIME type for Speaking", example = "audio/mp3")
        private String audioMimeType;
    }
}
