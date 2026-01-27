package com.us.aivstep.dto.vstep.practice;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import java.util.Map;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for part answers in submit request.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Schema(description = "Part answers for practice submission")
public class PartAnswerRequest {
    
    @JsonProperty("part_id")
    @Schema(description = "Part ID", example = "1")
    private Long partId;
    
    @JsonProperty("part_number")
    @Schema(description = "Part number", example = "1")
    private Integer partNumber;
    
    @JsonProperty("mcq_answers")
    @Schema(description = "Multiple choice answers: {questionNumber: answer}", example = "{\"1\": \"A\", \"2\": \"B\", \"3\": \"C\"}")
    private Map<Integer, String> mcqAnswers;
    
    @JsonProperty("free_text_answer")
    @Schema(description = "Free text answer for writing/speaking", example = "This is my essay answer...")
    private String freeTextAnswer;
}
