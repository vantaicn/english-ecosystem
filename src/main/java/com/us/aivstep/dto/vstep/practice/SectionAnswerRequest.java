package com.us.aivstep.dto.vstep.practice;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for section answers in submit request.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Schema(description = "Section answers for practice submission")
public class SectionAnswerRequest {
    
    @JsonProperty("section_history_id")
    @Schema(description = "Section history ID from start practice response", example = "1")
    private Long sectionHistoryId;
    
    @Schema(description = "List of part answers")
    private List<PartAnswerRequest> parts;
}
