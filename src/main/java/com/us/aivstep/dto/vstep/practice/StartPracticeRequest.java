package com.us.aivstep.dto.vstep.practice;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.vstep.EVstepSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for starting a VSTEP practice session.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Schema(description = "Request for starting a VSTEP practice session")
public class StartPracticeRequest {
    
    @NotNull(message = "Test ID is required")
    @JsonProperty("test_id")
    @Schema(description = "ID of the test to practice", example = "1")
    private Long testId;
    
    @Schema(description = "List of skills to practice (L, R, W, S)", example = "[\"L\", \"R\"]")
    private List<EVstepSkill> sections;
    
    @JsonProperty("section_details")
    @Schema(description = "Detailed section configuration with specific parts")
    private List<SectionDetailRequest> sectionDetails;
}
