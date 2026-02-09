package com.us.aivstep.dto.flyer.sectionpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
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
 * Request to submit Flyer Reading & Writing practice answers.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Reading & Writing practice submission request")
public class SubmitFlyerReadingWritingPracticeRequest {
    
    @NotNull(message = "Submit time is required")
    @Schema(description = "Time when practice was submitted", example = "2026-01-28T10:30:00")
    @JsonProperty("submit_time")
    private LocalDateTime submitTime;
    
    @NotEmpty(message = "At least one part answer is required")
    @Valid
    @Schema(description = "Answers for each reading & writing part")
    @JsonProperty("part_answers")
    private List<ReadingWritingPartAnswer> partAnswers;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Answers for a single reading & writing part")
    public static class ReadingWritingPartAnswer {
        
        @NotNull(message = "Part number is required")
        @Schema(description = "Part number", example = "1")
        @JsonProperty("part_number")
        private String partNumber;
        
        @NotNull(message = "Part ID is required")
        @Schema(description = "Part ID", example = "1")
        @JsonProperty("part_id")
        private Long partId;
        
        @Schema(description = "MCQ answers for Part 4. Format: {questionId: answerId}", 
                example = "{\"54\": \"83\", \"55\": \"86\"}")
        @JsonProperty("mcq_answers")
        private Map<String, String> mcqAnswers;
        
        @Schema(description = "Matching answers for Part 1, 2, 3. Format: {questionId: answerId}", 
                example = "{\"30\": \"47\", \"31\": \"48\"}")
        @JsonProperty("matching_answers")
        private Map<String, String> matchingAnswers;
        
        @Schema(description = "Text answers for Part 5, 6. Format: {questionId: userText}", 
                example = "{\"65\": \"in history\", \"66\": \"bus\"}")
        @JsonProperty("text_answers")
        private Map<String, String> textAnswers;
        
        @Schema(description = "Free text answer for Part 7 (writing task)")
        @JsonProperty("free_text_answer")
        private String freeTextAnswer;
    }
}
