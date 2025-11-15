package com.us.aivstep.dto.flyer;

import com.us.aivstep.entity.FlyerListeningPart;
import java.util.List;
import java.util.stream.Collectors;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer listening part detail response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ListeningPartDetailResponse {
    
    private Long id;
    private String partNumber;
    private String audioUrl;
    private String content;
    private String transcript;
    private String imageUrl;
    private Integer questionCount;
    private List<FlyerQuestionDetailResponse> questions;
    
    /**
     * Convert entity to DTO.
     */
    public static ListeningPartDetailResponse fromEntity(FlyerListeningPart entity) {
        List<FlyerQuestionDetailResponse> questionDtos = entity.getQuestions() != null
            ? entity.getQuestions().stream()
                .map(FlyerQuestionDetailResponse::fromEntity)
                .collect(Collectors.toList())
            : List.of();
        
        return ListeningPartDetailResponse.builder()
            .id(entity.getId())
            .partNumber(entity.getPartNumber())
            .audioUrl(entity.getAudioUrl())
            .content(entity.getContent())
            .transcript(entity.getTranscript())
            .imageUrl(entity.getImageUrl())
            .questionCount(questionDtos.size())
            .questions(questionDtos)
            .build();
    }
}
