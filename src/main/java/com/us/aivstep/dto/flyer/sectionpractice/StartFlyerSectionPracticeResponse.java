package com.us.aivstep.dto.flyer.sectionpractice;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after starting a Flyer section practice session.
 * Contains all necessary information including questions for the user to start practicing.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartFlyerSectionPracticeResponse {
    
    private Long historyId;
    
    private Long sectionId;
    
    private String sectionName;
    
    private EFlyerSkill skill;
    
    private LocalDateTime startTime;
    
    private Integer durationMinutes;
    
    private List<PartSummary> parts;
    
    /**
     * Summary of a part including all questions.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartSummary {
        private String partNumber;
        
        private Long partId;
        
        private Integer questionCount;
        
        // For Listening/Speaking parts
        private String audioUrl;
        
        // For Reading/Writing parts
        private String content;
        
        // For parts with images
        private String imageUrl;
        
        // Questions for this part
        private List<QuestionDetail> questions;
        
        // Answer choices at part level (for Part 1, 3, 5 matching type)
        private List<AnswerChoice> partAnswerChoices;
    }
    
    /**
     * Question details for Flyer questions.
     * Note: Does NOT include correct answers for security.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionDetail {
        private Long questionId;
        
        private Integer questionNumber;
        
        private String questionText;
        
        private String imageUrl;
        
        // Available answer choices (without marking correct ones)
        private List<AnswerChoice> answerChoices;
    }
    
    /**
     * Answer choice for a question.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class AnswerChoice {
        private Long answerId;
        
        private String content;
        
        private String imageUrl;
        
        // Note: NO isCorrect field - security measure
    }
}
