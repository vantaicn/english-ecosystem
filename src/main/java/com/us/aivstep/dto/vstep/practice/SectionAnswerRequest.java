package com.us.aivstep.dto.vstep.practice;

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
public class SectionAnswerRequest {
    
    private Long sectionHistoryId;  // Changed from sectionId
    
    private List<PartAnswerRequest> parts;
}
