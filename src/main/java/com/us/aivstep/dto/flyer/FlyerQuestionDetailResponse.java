package com.us.aivstep.dto.flyer;

import com.us.aivstep.entity.FlyerQuestion;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
import java.util.List;
import java.util.stream.Collectors;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for Flyer question detail response.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerQuestionDetailResponse {
    
    private Long id;
    private String questionText;
    private String explanation;
    private String imageUrl;
    private Integer questionNumber;
    private Long topicId;
    private String topicName;
    private EFlyerQuestionType type;
    private List<FlyerAnswerDetailResponse> answers;
    
    /**
     * Convert entity to DTO.
     */
    public static FlyerQuestionDetailResponse fromEntity(FlyerQuestion entity) {
        List<FlyerAnswerDetailResponse> answerDtos = entity.getAnswers() != null
            ? entity.getAnswers().stream()
                .map(FlyerAnswerDetailResponse::fromEntity)
                .collect(Collectors.toList())
            : List.of();
        
        return FlyerQuestionDetailResponse.builder()
            .id(entity.getId())
            .questionText(entity.getQuestionText())
            .explanation(entity.getExplanation())
            .imageUrl(entity.getImageUrl())
            .questionNumber(entity.getQuestionNumber())
            .topicId(entity.getTopic() != null ? entity.getTopic().getId() : null)
            .topicName(entity.getTopic() != null ? entity.getTopic().getName() : null)
            .type(entity.getType())
            .answers(answerDtos)
            .build();
    }
}
