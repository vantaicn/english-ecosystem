package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for VSTEP section detailed response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSectionDetailResponse {
    
    private Long id;
    
    private EVstepSkill skill;
    
    @JsonProperty("duration_minutes")
    private Integer durationMinutes;
    
    private String name;
    
    @JsonProperty("test_id")
    private Long testId;
    
    @JsonProperty("test_name")
    private String testName;
    
    @JsonProperty("is_standalone")
    private Boolean isStandalone;
    
    // Unified parts list - only contains parts for the section's skill
    private List<PartDetail> parts;
    
    @JsonProperty("total_parts")
    private Integer totalParts;
    
    @JsonProperty("total_questions")
    private Integer totalQuestions;
    
    @JsonProperty("attempt_count")
    private Integer attemptCount;
    
    // User's completion history for this section (only COMPLETED attempts)
    @JsonProperty("user_histories")
    private List<SectionHistorySummary> userHistories;
    
    /**
     * Unified part detail that works for all skill types.
     * Fields are optional and only populated based on skill type.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonInclude(JsonInclude.Include.NON_NULL)
    public static class PartDetail {
        private Long id;
        
        @JsonProperty("section_id")
        private Long sectionId;
        
        @JsonProperty("section_skill")
        private String sectionSkill;
        
        @JsonProperty("part_number")
        private Integer partNumber;
        
        // For Listening
        private String audio;
        private String transcript;
        private String topics;
        
        // For Reading
        private String topic;
        private String passage;
        
        // For Writing
        private String description;
        private String sample;
        
        // For Speaking
        private String name;
        @JsonProperty("audio_sample_url")
        private String audioSampleUrl;
        @JsonProperty("transcript_sample")
        private String transcriptSample;
        
        @JsonProperty("question_count")
        private Integer questionCount;
        
        // Questions (only for L/R)
        private List<MultipleChoiceQuestionDetailResponse> questions;
        
        @JsonProperty("created_at")
        private LocalDateTime createdAt;
        
        @JsonProperty("updated_at")
        private LocalDateTime updatedAt;
    }
}
