package com.us.aivstep.dto.vstep.sectionpractice;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after submitting section practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SubmitSectionPracticeResponse {
    
    private Long historyId;
    
    private String status;
    
    private LocalDateTime submitTime;
    
    private Double overallScore;
    
    private List<PartResult> partResults;
    
    private Boolean reviewAvailable;
    
    /**
     * Indicates if the associated full test practice has been completed.
     * If true, frontend should call GET /api/full-test-practice/{id}/result
     * Null if this section is not part of a full test.
     */
    private Boolean fullTestCompleted;
    
    // ========================================
    // Speaking-specific AI Assessment Details
    // (Optional - only populated for Speaking skill)
    // ========================================
    
    /**
     * Overall scores for speaking assessment.
     * Map key: criterion name (e.g., "grammar", "vocabulary", "pronunciation", "fluency", "organization")
     * Map value: SpeakingOverallScore with score and comment
     */
    private Map<String, SpeakingOverallScore> speakingOverallScores;
    
    /**
     * Observations for each part in speaking assessment.
     */
    private List<SpeakingPartObservation> speakingPartObservations;
    
    /**
     * CEFR band level (e.g., "B1", "B2", "C1").
     * For speaking overall assessment.
     */
    private String bandLevel;
    
    /**
     * List of strengths identified by AI for speaking.
     */
    private List<String> strengths;
    
    /**
     * Map of errors by category (e.g., "grammar", "vocabulary", "pronunciation").
     * For speaking assessment.
     */
    private Map<String, List<String>> speakingErrors;
    
    /**
     * List of areas for improvement identified by AI for speaking.
     */
    private List<String> improvements;
    
    // ========================================
    // Writing-specific AI Assessment Details
    // (Optional - only populated for Writing skill)
    // ========================================
    
    /**
     * Writing assessment results for each task.
     * List will contain results for Task 1 and/or Task 2.
     * Only populated for Writing skill.
     */
    private List<WritingTaskResult> writingTaskResults;
    
    /**
     * Overall band level for writing assessment (CEFR).
     * Only populated for Writing skill.
     */
    private String writingBandLevel;
    
    /**
     * Overall score for writing (weighted average of all tasks).
     * Only populated for Writing skill.
     */
    private Double writingOverallScore;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartResult {
        // Common fields for all skills
        private Integer partNumber;
        private Long partId;
        private Integer correctCount;      // For L/R only
        private Integer totalQuestions;
        private Double score;
        private Boolean scored;
        
    }
    
    /**
     * Nested class for detailed score of a specific criterion.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ScoreDetail {
        private Double score;
        private String comment;
    }
    
    /**
     * Nested class for speaking overall score.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SpeakingOverallScore {
        private Double score;
        private String comment;
    }
    
    /**
     * Nested class for speaking part observation.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SpeakingPartObservation {
        private String part;
        private List<String> keyObservations;
    }
    
    /**
     * Nested class for writing task assessment result.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class WritingTaskResult {
        
        /**
         * Task type ("Task 1" or "Task 2").
         */
        private String taskType;
        
        /**
         * Word count of student's answer.
         */
        private Integer wordCount;
        
        /**
         * Detailed scores breakdown by criteria.
         * Map key: criterion name (e.g., "task_fulfillment", "organization", "vocabulary", "grammar")
         * Map value: ScoreDetail with score and comment
         */
        private Map<String, ScoreDetail> detailedScores;
        
        /**
         * Final score for this task (out of 10).
         */
        private Double finalScore;
        
        /**
         * Weighted score (for overall calculation).
         */
        private Double weightedScore;
        
        /**
         * Weight of this task (e.g., 0.33 for Task 1, 0.67 for Task 2).
         */
        private Double weight;
        
        /**
         * CEFR band level for this specific task (e.g., "B1", "B2", "C1").
         */
        private String bandLevel;
        
        /**
         * List of strengths identified by AI for this task.
         */
        private List<String> strengths;
        
        /**
         * List of areas for improvement identified by AI for this task.
         */
        private List<String> improvements;
        
        /**
         * Personalized advice from AI for this task.
         */
        private String advice;
    }
}
