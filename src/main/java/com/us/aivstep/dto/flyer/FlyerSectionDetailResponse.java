package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer section detail response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer section detail response")
public class FlyerSectionDetailResponse {
    
    @Schema(description = "Section ID", example = "1")
    private Long id;
    
    @Schema(description = "Skill type", example = "L")
    private EFlyerSkill skill;
    
    @JsonProperty("duration_minutes")
    @Schema(description = "Duration in minutes", example = "25")
    private Integer durationMinutes;
    
    @Schema(description = "Section name", example = "Listening Section")
    private String name;
    
    @JsonProperty("test_id")
    @Schema(description = "Parent test ID", example = "1")
    private Long testId;
    
    @JsonProperty("test_name")
    @Schema(description = "Parent test name", example = "Flyer Practice Test 1")
    private String testName;
    
    @JsonProperty("is_standalone")
    @Schema(description = "Whether this section is standalone", example = "false")
    private Boolean isStandalone;
    
    @JsonProperty("total_parts")
    @Schema(description = "Total number of parts", example = "5")
    private Integer totalParts;
    
    @JsonProperty("total_questions")
    @Schema(description = "Total number of questions", example = "25")
    private Integer totalQuestions;
    
    @JsonProperty("attempt_count")
    @Schema(description = "Total number of attempts by all users", example = "100")
    private Integer attemptCount;
    
    @JsonProperty("user_histories")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "User's completion history for this section")
    private List<FlyerSectionHistorySummary> userHistories;
}

