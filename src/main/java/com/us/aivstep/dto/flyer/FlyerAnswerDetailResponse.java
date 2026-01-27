package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.FlyerPartAnswer;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer answer detail response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Flyer answer option detail")
public class FlyerAnswerDetailResponse {
    
    @Schema(description = "Answer ID", example = "1")
    private Long id;
    
    @JsonProperty("image_url")
    @Schema(description = "Answer image URL", example = "https://example.com/images/answer-a.jpg")
    private String imageUrl;
    
    @Schema(description = "Answer text content", example = "Grey")
    private String content;
    
    @JsonProperty("is_correct")
    @Schema(description = "Whether this is the correct answer", example = "true")
    private Boolean isCorrect;
    
    @Schema(description = "Answer type", example = "MCQ")
    private EFlyerQuestionType type;
    
    /**
     * Convert entity to DTO.
     */
    public static FlyerAnswerDetailResponse fromEntity(FlyerPartAnswer entity) {
        return FlyerAnswerDetailResponse.builder()
            .id(entity.getId())
            .imageUrl(entity.getImageUrl())
            .content(entity.getContent())
            .isCorrect(entity.getIsCorrect())
            .type(entity.getType())
            .build();
    }
}
