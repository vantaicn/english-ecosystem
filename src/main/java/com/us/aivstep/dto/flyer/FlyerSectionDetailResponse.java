package com.us.aivstep.dto.flyer;

import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer section detail response (with all parts and questions).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionDetailResponse {
    
    private Long id;
    private EFlyerSkill skill;
    private Integer durationMinutes;
    private String name;
    private Long testId;
    private String testName;
    private Boolean isStandalone;
    
    // Different part types based on skill
    private List<ListeningPartDetailResponse> listeningParts;
    private List<ReadingWritingPartDetailResponse> readingWritingParts;
    private List<SpeakingPartDetailResponse> speakingParts;
    
    private Integer totalParts;
    private Integer totalQuestions;
}
