package com.us.aivstep.dto.flyer.sectionpractice;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Detailed results response for a completed Flyer section practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionPracticeResultResponse {
    
    private Long historyId;
    
    private Long sectionId;
    
    private String sectionName;
    
    private EFlyerSkill skill;
    
    private LocalDateTime startTime;
    
    private LocalDateTime endTime;
    
    private Double overallScore;
    
    private String review;
    
    private String status;
    
    private List<PartResultDetail> partResults;
    
    /**
     * Detailed result for a single part.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartResultDetail {
        private String partNumber;
        private Long partId;
        private String content;
        private String audioUrl;
        private String imageUrl;
        private Double score;
        private String review;
        
        // For MCQ parts - question details with user answers
        private List<QuestionResultDetail> questionResults;
        
        // For writing/speaking parts
        private String userAnswer;
        private String aiReview;
    }
    
    /**
     * Detailed result for a single MCQ question.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionResultDetail {
        private Long questionId;
        private Integer questionNumber;
        private String questionText;
        private String imageUrl;
        
        // What user selected
        private Long userSelectedAnswerId;
        private String userSelectedContent;
        
        // Correct answer
        private Long correctAnswerId;
        private String correctAnswerContent;
        
        private Boolean isCorrect;
        private String explanation;
    }
}
