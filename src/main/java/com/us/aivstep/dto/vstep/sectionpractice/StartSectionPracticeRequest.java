package com.us.aivstep.dto.vstep.sectionpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request to start a section practice session.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request for starting a VSTEP section practice session")
public class StartSectionPracticeRequest {
    
    @NotNull(message = "Section ID is required")
    @JsonProperty("section_id")
    @Schema(description = "ID of the section to practice", example = "1")
    private Long sectionId;
    
    @JsonProperty("part_numbers")
    @Schema(description = "Optional: specific part numbers to practice. If null/empty, all parts will be included", 
            example = "[1, 2, 3]")
    private List<Integer> partNumbers;
    
    @JsonProperty("full_test_history_id")
    @Schema(description = "Optional: Link to a full test history for full test mode", example = "1")
    private Long fullTestHistoryId;
}
