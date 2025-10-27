package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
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
    
    @JsonProperty("listening_parts")
    private List<ListeningPartDetailResponse> listeningParts;
    
    @JsonProperty("reading_parts")
    private List<ReadingPartDetailResponse> readingParts;
    
    @JsonProperty("writing_parts")
    private List<WritingPartDetailResponse> writingParts;
    
    @JsonProperty("speaking_parts")
    private List<SpeakingPartDetailResponse> speakingParts;
    
    @JsonProperty("total_parts")
    private Integer totalParts;
    
    @JsonProperty("total_questions")
    private Integer totalQuestions;
}
