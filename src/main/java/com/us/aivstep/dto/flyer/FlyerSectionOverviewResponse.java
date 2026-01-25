package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer section overview (used in lists).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerSectionOverviewResponse {
    
    private Long id;
    
    private EFlyerSkill skill;
    
    @JsonProperty("duration_minutes")
    private Integer durationMinutes;
    
    private String name;
    
    @JsonProperty("test_id")
    private Long testId;
    
    @JsonProperty("test_name")
    private String testName;
    
    @JsonProperty("part_count")
    private Integer partCount;
    
    @JsonProperty("is_standalone")
    private Boolean isStandalone;
    
    // User progress tracking fields
    @JsonProperty("has_attempted")
    private Boolean hasAttempted;
    
    @JsonProperty("highest_score")
    private BigDecimal highestScore;
    
    @JsonProperty("last_completed_at")
    private LocalDateTime lastCompletedAt;
}
