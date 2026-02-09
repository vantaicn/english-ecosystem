package com.us.aivstep.dto.flyer.sectionpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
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
    
    @JsonProperty("history_id")
    private Long historyId;
    
    @JsonProperty("section_id")
    private Long sectionId;
    
    @JsonProperty("section_name")
    private String sectionName;
    
    private EFlyerSkill skill;
    
    @JsonProperty("start_time")
    private LocalDateTime startTime;
    
    @JsonProperty("end_time")
    private LocalDateTime endTime;
    
    @JsonProperty("overall_score")
    private Double overallScore;
    
    private String review;
    
    private String status;
    
    @JsonProperty("part_results")
    private List<PartResultDetail> partResults;
    
    /**
     * Answer choice for display in result.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class AnswerChoice {
        @JsonProperty("answer_id")
        private Long answerId;
        
        private String content;
        
        @JsonProperty("image_url")
        private String imageUrl;
    }
    
    /**
     * Detailed result for a single part.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartResultDetail {
        @JsonProperty("part_number")
        private String partNumber;
        
        @JsonProperty("part_id")
        private Long partId;
        
        private String content;
        
        @JsonProperty("audio_url")
        private String audioUrl;
        
        @JsonProperty("image_url")
        private String imageUrl;
        
        private String transcript;  // Transcript for listening parts
        
        private Double score;
        
        private String review;
        
        // For MCQ parts - question details with user answers
        @JsonProperty("question_results")
        private List<QuestionResultDetail> questionResults;
        
        // Part-level answer choices (for matching type parts: Listening Part 1,3,5 / RW Part 1,2,3)
        @JsonProperty("part_answer_choices")
        private List<AnswerChoice> partAnswerChoices;
        
        // For writing/speaking parts
        @JsonProperty("user_answer")
        private String userAnswer;
        
        @JsonProperty("ai_review")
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
        @JsonProperty("question_id")
        private Long questionId;
        
        @JsonProperty("question_number")
        private Integer questionNumber;
        
        @JsonProperty("question_text")
        private String questionText;
        
        @JsonProperty("image_url")
        private String imageUrl;
        
        // Answer choices for this question (for MCQ type parts: Listening Part 4 / RW Part 4)
        @JsonProperty("answer_choices")
        private List<AnswerChoice> answerChoices;
        
        // What user selected
        @JsonProperty("user_selected_answer_id")
        private Long userSelectedAnswerId;
        
        @JsonProperty("user_selected_content")
        private String userSelectedContent;
        
        // Correct answer
        @JsonProperty("correct_answer_id")
        private Long correctAnswerId;
        
        @JsonProperty("correct_answer_content")
        private String correctAnswerContent;
        
        @JsonProperty("is_correct")
        private Boolean isCorrect;
        
        private String explanation;
    }
}
