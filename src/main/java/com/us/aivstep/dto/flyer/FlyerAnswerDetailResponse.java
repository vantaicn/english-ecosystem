package com.us.aivstep.dto.flyer;

import com.us.aivstep.entity.FlyerPartAnswer;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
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
public class FlyerAnswerDetailResponse {
    
    private Long id;
    private String imageUrl;
    private String content;
    private Boolean isCorrect;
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
