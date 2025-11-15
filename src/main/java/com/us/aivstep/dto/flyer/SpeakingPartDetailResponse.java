package com.us.aivstep.dto.flyer;

import com.us.aivstep.entity.FlyerSpeakingPart;
import java.util.List;
import java.util.stream.Collectors;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer speaking part detail response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SpeakingPartDetailResponse {
    
    private Long id;
    private String partNumber;
    private String audioUrl;
    private String transcript;
    private String imageUrl;
    private Integer questionCount;
    private List<FlyerQuestionDetailResponse> questions;
    
    /**
     * Convert entity to DTO.
     */
    public static SpeakingPartDetailResponse fromEntity(FlyerSpeakingPart entity) {
        List<FlyerQuestionDetailResponse> questionDtos = entity.getQuestions() != null
            ? entity.getQuestions().stream()
                .map(FlyerQuestionDetailResponse::fromEntity)
                .collect(Collectors.toList())
            : List.of();
        
        return SpeakingPartDetailResponse.builder()
            .id(entity.getId())
            .partNumber(entity.getPartNumber())
            .audioUrl(entity.getAudioUrl())
            .transcript(entity.getTranscript())
            .imageUrl(entity.getImageUrl())
            .questionCount(questionDtos.size())
            .questions(questionDtos)
            .build();
    }
}
