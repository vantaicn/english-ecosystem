package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import io.swagger.v3.oas.annotations.media.Schema;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer section overview (used in lists and detail view).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer section overview")
public class FlyerSectionOverviewResponse {
    
    @Schema(description = "Section ID", example = "1")
    private Long id;
    
    @Schema(description = "Skill type", example = "L")
    private EFlyerSkill skill;
    
    @JsonProperty("duration_minutes")
    @Schema(description = "Duration in minutes", example = "25")
    private Integer durationMinutes;
    
    @Schema(description = "Section name", example = "Listening Section")
    private String name;
    
    @JsonProperty("test_id")
    @Schema(description = "Parent test ID", example = "1")
    private Long testId;
    
    @JsonProperty("test_name")
    @Schema(description = "Parent test name", example = "Flyer Practice Test 1")
    private String testName;
    
    @JsonProperty("part_count")
    @Schema(description = "Number of parts", example = "5")
    private Integer partCount;
    
    @JsonProperty("is_standalone")
    @Schema(description = "Whether this section is standalone", example = "false")
    private Boolean isStandalone;
    
    @JsonProperty("attempt_count")
    @Schema(description = "Total number of attempts by all users", example = "100")
    private Integer attemptCount;
    
    // User progress tracking fields
    @JsonProperty("has_attempted")
    @Schema(description = "Whether current user has completed this section", example = "true")
    private Boolean hasAttempted;
    
    @JsonProperty("highest_score")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "Highest shields achieved by current user (1-5, Cambridge Flyers scale)", example = "4")
    private BigDecimal highestScore;
    
    @JsonProperty("last_completed_at")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "Last time current user completed this section")
    private LocalDateTime lastCompletedAt;
    
    @JsonProperty("user_histories")
    @JsonInclude(JsonInclude.Include.NON_NULL)
    @Schema(description = "User's completion history (only COMPLETED attempts)")
    private List<FlyerSectionHistorySummary> userHistories;
}

