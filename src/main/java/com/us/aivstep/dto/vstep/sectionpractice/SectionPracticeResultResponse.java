package com.us.aivstep.dto.vstep.sectionpractice;

import com.us.aivstep.enums.vstep.EVstepSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Detailed result response for section practice.
 * Shows questions, user answers, correct answers, and reviews.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SectionPracticeResultResponse {
    
    private Long historyId;
    
    private SectionInfo section;
    
    private LocalDateTime startTime;
    
    private LocalDateTime endTime;
    
    private Double score;
    
    private String overallReview;
    
    private String status;
    
    private List<PartResult> parts;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SectionInfo {
        private Long sectionId;
        private String sectionName;
        private EVstepSkill skill;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartResult {
        private Long partId;
        private Integer partNumber;
        private Double score;
        private String review;
        private EVstepSkill type;
        
        // Part-level content (not duplicated per question)
        private String passage;  // For Reading parts
        private String audioUrl; // For Listening parts
        private List<TranscriptDetail> transcripts; // For Listening parts
        
        private List<QuestionResult> questions;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class TranscriptDetail {
        private String topic;
        private String transcript;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionResult {
        private Long questionId;
        private String questionText;
        private String questionType; // "multiple_choice" or "free_text"
        
        // For multiple choice
        private String optionA;
        private String optionB;
        private String optionC;
        private String optionD;
        private String correctAnswer;
        
        // User's answer and scoring
        private String userAnswer;
        private Boolean isCorrect; // null for free text questions
        private Double score; // for free text questions
        
        // Additional materials (if any)
        private String imageUrl;  // Question-level image
        private String explanation; // explanation for the correct answer
    }
}
