package com.us.aivstep.dto.vstep.practice;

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
public class SubmitPracticeRequest {
    
    @NotEmpty(message = "Sections are required")
    private List<SectionAnswerRequest> sections;
    
    @NotNull(message = "Submit time is required")
    private LocalDateTime submitTime;
}
