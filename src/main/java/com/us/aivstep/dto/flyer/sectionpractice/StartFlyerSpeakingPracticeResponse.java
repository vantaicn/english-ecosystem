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
 * Response for starting Flyer Speaking practice session.
 * Optimized for speaking skill structure.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer Speaking practice start response")
public class StartFlyerSpeakingPracticeResponse {
    
    @Schema(description = "History ID (session ID)", example = "58")
    private Long historyId;
    
    @Schema(description = "Section ID", example = "3")
    private Long sectionId;
    
    @Schema(description = "Section name", example = "Speaking")
    private String sectionName;
    
    @Schema(description = "Skill type", example = "S")
    private EFlyerSkill skill;
    
    @Schema(description = "Practice start time")
    private LocalDateTime startTime;
    
    @Schema(description = "Duration in minutes", example = "15")
    private Integer durationMinutes;
    
    @Schema(description = "List of speaking parts")
    private List<SpeakingPart> parts;
    
    /**
     * Speaking part structure.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Speaking part details")
    public static class SpeakingPart {
        @Schema(description = "Part number", example = "1")
        private String partNumber;
        
        @Schema(description = "Part ID", example = "1")
        private Long partId;
        
        @Schema(description = "Number of questions", example = "2")
        private Integer questionCount;
        
        @Schema(description = "Image URL or JSON array of images (nullable)")
        private String imageUrl;
        
        @Schema(description = "Part content/instructions (nullable)")
        private String content;

        @Schema(description = "Transcript of the audio (nullable)")
        private String transcript;
        
        @Schema(description = "List of questions (empty for Part 4, 5)")
        private List<SpeakingQuestion> questions;
    }
    
    /**
     * Speaking question structure.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Speaking question details")
    public static class SpeakingQuestion {
        @Schema(description = "Question ID", example = "79")
        private Long questionId;
        
        @Schema(description = "Question number", example = "1")
        private Integer questionNumber;
        
        @Schema(description = "Question text", example = "What's your name?")
        private String questionText;
        
        @Schema(description = "Question image URL (nullable)")
        private String imageUrl;
        
        @Schema(description = "Sample answers for reference")
        private List<SampleAnswer> answerChoices;
    }
    
    /**
     * Sample answer for speaking questions.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Schema(description = "Sample answer")
    public static class SampleAnswer {
        @Schema(description = "Answer ID", example = "131")
        private Long answerId;
        
        @Schema(description = "Sample answer text", example = "My name is Jenda.")
        private String content;
        
        @Schema(description = "Answer image URL (nullable)")
        private String imageUrl;
    }
}
