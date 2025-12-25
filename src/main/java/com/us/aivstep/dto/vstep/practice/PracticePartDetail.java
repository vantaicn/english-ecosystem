package com.us.aivstep.dto.vstep.practice;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for practice part details.
 * Unified structure that works for all skill types (L, R, W, S).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@JsonInclude(JsonInclude.Include.NON_NULL)
public class PracticePartDetail {
    
    private Long partId;
    
    @JsonProperty("part_number")
    private Integer partNumber;
    
    @JsonProperty("question_count")
    private Integer questionCount;
    
    // For Listening
    @JsonProperty("audio_url")
    private String audioUrl;
    
    private String transcript;
    
    // For Reading
    private String passage;
    
    // For Writing/Speaking
    @JsonProperty("task_description")
    private String taskDescription;
    
    private String sample;
    
    // Questions (only for L/R MCQ)
    private List<QuestionDetail> questions;
    
    /**
     * Question details for MCQ (Listening/Reading).
     * Note: Does NOT include correctAnswer for security.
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
        
        @JsonProperty("option_a")
        private String optionA;
        
        @JsonProperty("option_b")
        private String optionB;
        
        @JsonProperty("option_c")
        private String optionC;
        
        @JsonProperty("option_d")
        private String optionD;
        
        // Note: NO correctAnswer field - security measure
    }
}
