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
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartAnswerRequest {
        
        @NotNull(message = "Part number is required")
        private Integer partNumber;
        
        @NotEmpty(message = "Question answers are required")
        @Valid
        private List<QuestionAnswerRequest> questionAnswers;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionAnswerRequest {
        
        @NotNull(message = "Question ID is required")
        private Long questionId;
        
        /**
         * For multiple choice: A, B, C, D
         * For free text (Writing/Speaking): the answer text.
         */
        private String answer;
    }
}
