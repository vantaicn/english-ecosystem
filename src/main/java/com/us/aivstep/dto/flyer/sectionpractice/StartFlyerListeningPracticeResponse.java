package com.us.aivstep.dto.flyer.sectionpractice;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response for starting Flyer Listening practice session.
 * Optimized for listening skill structure.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer Listening practice start response")
public class StartFlyerListeningPracticeResponse {
    
    @Schema(description = "History ID (session ID)", example = "56")
    private Long historyId;
    
    @Schema(description = "Section ID", example = "1")
    private Long sectionId;
    
    @Schema(description = "Section name", example = "Listening")
    private String sectionName;
    
    @Schema(description = "Skill type", example = "L")
    private EFlyerSkill skill;
    
    @Schema(description = "Practice start time")
    private LocalDateTime startTime;
    
    @Schema(description = "Duration in minutes", example = "20")
    private Integer durationMinutes;
    
    @Schema(description = "List of listening parts")
    private List<ListeningPart> parts;
    
    /**
     * Listening part structure.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Listening part details")
    public static class ListeningPart {
        @Schema(description = "Part number", example = "1")
        private String partNumber;
        
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @Schema(description = "Number of questions", example = "6")
        private Integer questionCount;
        
        @Schema(description = "Audio URL (nullable for some parts)")
        private String audioUrl;
        
        @Schema(description = "Part content/instructions (nullable)")
        private String content;
        
        @Schema(description = "Image URL for the part (nullable)")
        private String imageUrl;
        
        @Schema(description = "List of questions")
        private List<ListeningQuestion> questions;
        
        @Schema(description = "Part-level answer choices (for matching types)")
        private List<AnswerChoice> partAnswerChoices;
    }
    
    /**
     * Listening question structure.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Listening question details")
    public static class ListeningQuestion {
        @Schema(description = "Question ID", example = "1")
        private Long questionId;
        
        @Schema(description = "Question number", example = "0")
        private Integer questionNumber;
        
        @Schema(description = "Question text", example = "(1,3)")
        private String questionText;
        
        @Schema(description = "Question image URL (nullable)")
        private String imageUrl;
        
        @Schema(description = "Question-level answer choices (for Part 4 MCQ)")
        private List<AnswerChoice> answerChoices;

        @Schema(description = "Correct answer ID, only present for example questions (questionNumber == 0)")
        private Long correctAnswerId;

        @Schema(description = "Correct answer text, only present for example questions (questionNumber == 0). Populated for text-fill parts that have no answer pool.")
        private String correctAnswerContent;
    }
    
    /**
     * Answer choice (for part or question level).
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Answer choice")
    public static class AnswerChoice {
        @Schema(description = "Answer ID", example = "1")
        private Long answerId;
        
        @Schema(description = "Answer content text (nullable)")
        private String content;
        
        @Schema(description = "Answer image URL (nullable)")
        private String imageUrl;
    }
}
