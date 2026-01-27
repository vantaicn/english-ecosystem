package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.FlyerReadingWritingPart;
import io.swagger.v3.oas.annotations.media.Schema;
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
@Schema(description = "Flyer reading & writing part detail")
public class ReadingWritingPartDetailResponse {
    
    @Schema(description = "Part ID", example = "1")
    private Long id;
    
    @JsonProperty("part_number")
    @Schema(description = "Part number", example = "1")
    private String partNumber;
    
    @Schema(description = "Part content/passage", example = "Read the story and choose the best words.")
    private String content;
    
    @JsonProperty("image_url")
    @Schema(description = "Image URL", example = "https://example.com/images/reading-1.jpg")
    private String imageUrl;
    
    @JsonProperty("topic_id")
    @Schema(description = "Topic ID", example = "1")
    private Long topicId;
    
    @JsonProperty("topic_name")
    @Schema(description = "Topic name", example = "Daily Life")
    private String topicName;
    
    @JsonProperty("question_count")
    @Schema(description = "Number of questions", example = "7")
    private Integer questionCount;
    
    @Schema(description = "Questions in this part")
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
