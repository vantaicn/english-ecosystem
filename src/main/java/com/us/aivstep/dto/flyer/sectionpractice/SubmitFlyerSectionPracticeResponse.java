package com.us.aivstep.dto.flyer.sectionpractice;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response after submitting Flyer section practice.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SubmitFlyerSectionPracticeResponse {
    
    private Long historyId;
    
    private String status;
    
    private LocalDateTime submitTime;
    
    private Double overallScore;
    
    private List<PartResult> partResults;
    
    private Boolean reviewAvailable;
    
    /**
     * Indicates if the associated full test practice has been completed.
     * Null if this section is not part of a full test.
     */
    private Boolean fullTestCompleted;
    
    // ========================================
    // Section-level Scoring (Cambridge Flyers)
    // ========================================
    
    /**
     * Section-level shields (1-5) calculated from total correct answers.
     * Listening: 0-6=1, 7-12=2, 13-18=3, 19-22=4, 23-25=5
     * Reading & Writing: 0-10=1, 11-20=2, 21-30=3, 31-38=4, 39-44=5
     */
    private Integer sectionShields;
    
    /**
     * Total correct answers across ALL parts in the section.
     */
    private Integer sectionTotalCorrect;
    
    /**
     * Total questions across ALL parts in the section.
     */
    private Integer sectionTotalQuestions;
    
    // ========================================
    // Speaking-specific AI Assessment Details
    // ========================================
    
    private Map<String, SpeakingOverallScore> speakingOverallScores;
    
    private List<SpeakingPartObservation> speakingPartObservations;
    
    private String bandLevel;
    
    private List<String> strengths;
    
    private Map<String, List<String>> speakingErrors;
    
    private List<String> improvements;
    
    // ========================================
    // Writing-specific AI Assessment Details
    // ========================================
    
    private List<WritingTaskResult> writingTaskResults;
    
    private String writingBandLevel;
    
    private Double writingOverallScore;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartResult {
        private String partNumber;
        private Long partId;
        private Integer correctCount;
        private Integer totalQuestions;
        private Double score;       // Shields value (1-5, Cambridge Flyers scale)
        private Boolean scored;
        private Integer shields;    // 1-5 shields (Cambridge Flyers scale)
        private String review;      // JSON review data
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ScoreDetail {
        private Double score;
        private String comment;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SpeakingOverallScore {
        private Double score;
        private String comment;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class SpeakingPartObservation {
        private String part;
        private List<String> keyObservations;
    }
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class WritingTaskResult {
        private String taskType;
        private Integer wordCount;
        private Map<String, ScoreDetail> detailedScores;
        private Double finalScore;
        private Double weightedScore;
        private Double weight;
        private String bandLevel;
        private List<String> strengths;
        private List<String> improvements;
        private String advice;
    }
}
