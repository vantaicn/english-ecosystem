package com.us.aivstep.dto.vstep.fulltestpractice;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for starting a full VSTEP test practice session.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Request for starting a full VSTEP test practice session")
public class StartFullTestPracticeRequest {
    
    @NotNull(message = "Test ID is required")
    @JsonProperty("test_id")
    @Schema(description = "ID of the test to practice", example = "1")
    private Long testId;
}
