package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.FlyerQuestion;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
import io.swagger.v3.oas.annotations.media.Schema;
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
@Schema(description = "Flyer question detail")
public class FlyerQuestionDetailResponse {
    
    @Schema(description = "Question ID", example = "1")
    private Long id;
    
    @JsonProperty("question_text")
    @Schema(description = "Question text", example = "What color is the cat?")
    private String questionText;
    
    @Schema(description = "Answer explanation", example = "The cat is described as grey in the audio.")
    private String explanation;
    
    @JsonProperty("image_url")
    @Schema(description = "Question image URL", example = "https://example.com/images/q1.jpg")
    private String imageUrl;
    
    @JsonProperty("question_number")
    @Schema(description = "Question number", example = "1")
    private Integer questionNumber;
    
    @JsonProperty("topic_id")
    @Schema(description = "Topic ID", example = "1")
    private Long topicId;
    
    @JsonProperty("topic_name")
    @Schema(description = "Topic name", example = "Animals")
    private String topicName;
    
    @Schema(description = "Question type", example = "MCQ")
    private EFlyerQuestionType type;
    
    @Schema(description = "Answer options")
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
