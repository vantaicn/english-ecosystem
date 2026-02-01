package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer section summary (basic info without parts details).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer section summary")
public class FlyerSectionSummary {
    
    @Schema(description = "Section ID", example = "1")
    private Long id;
    
    @Schema(description = "Skill type", example = "L")
    private EFlyerSkill skill;
    
    @JsonProperty("duration_minutes")
    @Schema(description = "Duration in minutes", example = "25")
    private Integer durationMinutes;
    
    @Schema(description = "Section name", example = "Listening Section")
    private String name;
    
    @JsonProperty("parts_count")
    @Schema(description = "Number of parts", example = "5")
    private Integer partsCount;
    
    @JsonProperty("questions_count")
    @Schema(description = "Number of questions", example = "25")
    private Integer questionsCount;
}
