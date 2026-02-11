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
 * Request to submit Flyer Listening practice answers.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Listening practice submission request")
public class SubmitFlyerListeningPracticeRequest {
    
    @NotNull(message = "Submit time is required")
    @Schema(description = "Time when practice was submitted", example = "2026-01-28T10:30:00")
    @JsonProperty("submit_time")
    private LocalDateTime submitTime;
    
    @NotEmpty(message = "At least one part answer is required")
    @Valid
    @Schema(description = "Answers for each listening part")
    @JsonProperty("part_answers")
    private List<ListeningPartAnswer> partAnswers;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Answers for a single listening part")
    public static class ListeningPartAnswer {
        
        @NotNull(message = "Part number is required")
        @Schema(description = "Part number", example = "1")
        @JsonProperty("part_number")
        private String partNumber;
        
        @NotNull(message = "Part ID is required")
        @Schema(description = "Part ID", example = "1")
        @JsonProperty("part_id")
        private Long partId;
        
        @Schema(description = "MCQ answers for Part 4. Format: {questionId: answerId}", 
                example = "{\"19\": \"21\", \"20\": \"24\"}")
        @JsonProperty("mcq_answers")
        private Map<String, String> mcqAnswers;
        
        @Schema(description = "Matching answers for Part 1, 3, 5. Format: {questionId: answerId}", 
                example = "{\"1\": \"1\", \"2\": \"3\"}")
        @JsonProperty("matching_answers")
        private Map<String, String> matchingAnswers;
        
        @Schema(description = "Text answers for Part 2. Format: {questionId: userText}", 
                example = "{\"7\": \"6:30\", \"8\": \"moon\"}")
        @JsonProperty("text_answers")
        private Map<String, String> textAnswers;
    }
}
