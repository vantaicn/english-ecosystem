package com.us.aivstep.dto.vstep.practice;

import com.fasterxml.jackson.annotation.JsonProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for submitting practice answers.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Schema(description = "Request for submitting practice answers")
public class SubmitPracticeRequest {
    
    @NotEmpty(message = "Sections are required")
    @Schema(description = "List of section answers")
    private List<SectionAnswerRequest> sections;
    
    @NotNull(message = "Submit time is required")
    @JsonProperty("submit_time")
    @Schema(description = "Time when the practice was submitted", example = "2026-01-27T10:30:00")
    private LocalDateTime submitTime;
}
