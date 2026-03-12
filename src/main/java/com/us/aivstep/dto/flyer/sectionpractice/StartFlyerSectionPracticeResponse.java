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
 * Response after starting a Flyer section practice session.
 * Contains all necessary information including questions for the user to start practicing.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartFlyerSectionPracticeResponse {
    
    @JsonProperty("history_id")
    private Long historyId;
    
    @JsonProperty("section_id")
    private Long sectionId;
    
    @JsonProperty("section_name")  
    private String sectionName;
    
    private EFlyerSkill skill;
    
    @JsonProperty("start_time")
    private LocalDateTime startTime;
    
    @JsonProperty("duration_minutes")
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
        @JsonProperty("part_number")
        private String partNumber;
        
        @JsonProperty("part_id")
        private Long partId;
        
        @JsonProperty("question_count")
        private Integer questionCount;
        
        // For Listening/Speaking parts
        @JsonProperty("audio_url")
        private String audioUrl;
        
        // For Reading/Writing parts
        private String content;
        
        // For parts with images
        @JsonProperty("image_url")
        private String imageUrl;
        
        // Questions for this part
        private List<QuestionDetail> questions;
        
        // Answer choices at part level (for Part 1, 3, 5 matching type)
        @JsonProperty("part_answer_choices")
        private List<AnswerChoice> partAnswerChoices;
    }
    
    /**
     * Question details for Flyer questions.
     * Note: Does NOT include correct answers for security, except for example questions.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionDetail {
        @JsonProperty("question_id")
        private Long questionId;
        
        @JsonProperty("question_number")
        private Integer questionNumber;
        
        @JsonProperty("question_text")
        private String questionText;
        
        @JsonProperty("image_url")
        private String imageUrl;
        
        // Available answer choices (without marking correct ones)
        @JsonProperty("answer_choices")
        private List<AnswerChoice> answerChoices;

        // Correct answer ID, only populated for example questions (questionNumber == 0)
        @JsonProperty("correct_answer_id")
        private Long correctAnswerId;

        // Correct answer text, only populated for example questions (questionNumber == 0)
        // Needed for text-fill parts (e.g. Part 2 Listening, Part 5/6 RW) where no answer pool exists
        @JsonProperty("correct_answer_content")
        private String correctAnswerContent;
    }
    
    /**
     * Answer choice for a question.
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
        
        // Note: NO isCorrect field - security measure
    }
}
