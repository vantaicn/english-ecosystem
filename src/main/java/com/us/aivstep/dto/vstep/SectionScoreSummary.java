package com.us.aivstep.dto.vstep;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section score summary in test history.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SectionScoreSummary {
    
    @JsonProperty("section_id")
    private Long sectionId;
    
    @JsonProperty("section_name")
    private String sectionName;
    
    private EVstepSkill skill;
    
    private BigDecimal score;
}
