package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section score in test history.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Score summary for a section in test history")
public class FlyerSectionScoreSummary {
    
    @JsonProperty("section_id")
    @Schema(description = "Section ID", example = "1")
    private Long sectionId;
    
    @JsonProperty("section_name")
    @Schema(description = "Section name", example = "Listening")
    private String sectionName;
    
    @Schema(description = "Skill type", example = "L")
    private EFlyerSkill skill;
    
    @Schema(description = "Shields for this section (1-5, Cambridge Flyers scale)", example = "4")
    private BigDecimal score;
}
