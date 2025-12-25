package com.us.aivstep.dto.vstep.sectionpractice;

import com.us.aivstep.enums.vstep.EVstepSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after starting a section practice session.
 * Contains all necessary information including questions for the user to start practicing.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartSectionPracticeResponse {
    
    private Long historyId;
    
    private Long sectionId;
    
    private String sectionName;
    
    private EVstepSkill skill;
    
    private LocalDateTime startTime;
    
    private Integer durationMinutes;
    
    private List<PartSummary> parts;
    
    /**
     * Summary of a part including all questions (for L/R) or task details (for W/S).
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartSummary {
        private Integer partNumber;
        
        private Long partId;
        
        private Integer questionCount;
        
        // For Listening parts
        private String audioUrl;
        
        // For Reading parts
        private String passage;
        
        // For Writing/Speaking parts
        private String taskDescription;
        
        // Questions (only for Listening/Reading MCQ)
        private List<QuestionDetail> questions;
    }
    
    /**
     * Question details for MCQ (Listening/Reading).
     * Note: Does NOT include correctAnswer for security.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionDetail {
        private Long questionId;
        
        private Integer questionNumber;
        
        private String questionText;
        
        private String optionA;
        
        private String optionB;
        
        private String optionC;
        
        private String optionD;
        
        // Note: NO correctAnswer field - security measure
    }
}
