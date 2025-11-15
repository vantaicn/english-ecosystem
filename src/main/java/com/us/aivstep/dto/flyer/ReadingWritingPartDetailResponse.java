package com.us.aivstep.dto.flyer;

import com.us.aivstep.entity.FlyerReadingWritingPart;
import java.util.List;
import java.util.stream.Collectors;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer reading & writing part detail response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReadingWritingPartDetailResponse {
    
    private Long id;
    private String partNumber;
    private String content;
    private String imageUrl;
    private Long topicId;
    private String topicName;
    private Integer questionCount;
    private List<FlyerQuestionDetailResponse> questions;
    
    /**
     * Convert entity to DTO.
     */
    public static ReadingWritingPartDetailResponse fromEntity(FlyerReadingWritingPart entity) {
        List<FlyerQuestionDetailResponse> questionDtos = entity.getQuestions() != null
            ? entity.getQuestions().stream()
                .map(FlyerQuestionDetailResponse::fromEntity)
                .collect(Collectors.toList())
            : List.of();
        
        return ReadingWritingPartDetailResponse.builder()
            .id(entity.getId())
            .partNumber(entity.getPartNumber())
            .content(entity.getContent())
            .imageUrl(entity.getImageUrl())
            .topicId(entity.getTopic() != null ? entity.getTopic().getId() : null)
            .topicName(entity.getTopic() != null ? entity.getTopic().getName() : null)
            .questionCount(questionDtos.size())
            .questions(questionDtos)
            .build();
    }
}
