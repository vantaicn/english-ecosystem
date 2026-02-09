package com.us.aivstep.dto.flyer.sectionpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request to start a Flyer section practice session.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StartFlyerSectionPracticeRequest {
    
    @NotNull(message = "Section ID is required")
    @JsonProperty("section_id")
    private Long sectionId;
    
    /**
     * Optional: specific part numbers to practice.
     * If null/empty, all parts will be included.
     */
    @JsonProperty("part_numbers")
    private List<Integer> partNumbers;
    
    /**
     * Optional: Link this section practice to a full test history.
     * When provided, this section will be part of a full test attempt.
     */
    @JsonProperty("full_test_history_id")
    private Long fullTestHistoryId;
}
