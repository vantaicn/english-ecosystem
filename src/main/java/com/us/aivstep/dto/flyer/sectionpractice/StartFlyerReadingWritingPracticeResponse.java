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
 * Response for starting Flyer Reading & Writing practice session.
 * Optimized for reading & writing skill structure.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer Reading & Writing practice start response")
public class StartFlyerReadingWritingPracticeResponse {
    
    @Schema(description = "History ID (session ID)", example = "57")
    private Long historyId;
    
    @Schema(description = "Section ID", example = "2")
    private Long sectionId;
    
    @Schema(description = "Section name", example = "Reading & Writing")
    private String sectionName;
    
    @Schema(description = "Skill type", example = "RW")
    private EFlyerSkill skill;
    
    @Schema(description = "Practice start time")
    private LocalDateTime startTime;
    
    @Schema(description = "Duration in minutes", example = "60")
    private Integer durationMinutes;
    
    @Schema(description = "List of reading & writing parts")
    private List<ReadingWritingPart> parts;
    
    /**
     * Reading & Writing part structure.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Reading & Writing part details")
    public static class ReadingWritingPart {
        @Schema(description = "Part number", example = "1")
        private String partNumber;
        
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @Schema(description = "Number of questions", example = "11")
        private Integer questionCount;
        
        @Schema(description = "Reading passage/instructions (nullable)")
        private String content;
        
        @Schema(description = "Image URL or JSON array of images (nullable)")
        private String imageUrl;
        
        @Schema(description = "List of questions (empty for Part 7)")
        private List<ReadingWritingQuestion> questions;
        
        @Schema(description = "Part-level answer choices (for matching types)")
        private List<AnswerChoice> partAnswerChoices;
    }
    
    /**
     * Reading & Writing question structure.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Reading & Writing question details")
    public static class ReadingWritingQuestion {
        @Schema(description = "Question ID", example = "30")
        private Long questionId;
        
        @Schema(description = "Question number", example = "0")
        private Integer questionNumber;
        
        @Schema(description = "Question text", example = "This person can fly to the moon in a rocket.")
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
        @Schema(description = "Answer ID", example = "47")
        private Long answerId;
        
        @Schema(description = "Answer content text (nullable)")
        private String content;
        
        @Schema(description = "Answer image URL (nullable)")
        private String imageUrl;
    }
}
