package com.us.aivstep.dto.vstep.admin;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.dto.vstep.MultipleChoiceQuestionDetailResponse;
import com.us.aivstep.enums.vstep.EVstepSkill;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AdminReadingSectionResponse {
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
    @JsonProperty("total_parts")
    private Integer totalParts;
    @JsonProperty("total_questions")
    private Integer totalQuestions;
    
    private List<AdminReadingPartResponse> parts;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class AdminReadingPartResponse {
        private Long id;
        @JsonProperty("part_number")
        private String partNumber;
        private String topic;
        private String passage;
        @JsonProperty("question_count")
        private Integer questionCount;
        private List<MultipleChoiceQuestionDetailResponse> questions;
    }
}
