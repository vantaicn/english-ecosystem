package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.FlyerSpeakingPart;
import io.swagger.v3.oas.annotations.media.Schema;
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
@Schema(description = "Flyer speaking part detail")
public class SpeakingPartDetailResponse {
    
    @Schema(description = "Part ID", example = "1")
    private Long id;
    
    @JsonProperty("part_number")
    @Schema(description = "Part number", example = "1")
    private String partNumber;
    
    @JsonProperty("audio_url")
    @Schema(description = "Audio prompt URL", example = "https://example.com/audio/speaking-prompt.mp3")
    private String audioUrl;
    
    @Schema(description = "Audio transcript", example = "Tell me about your favorite hobby.")
    private String transcript;
    
    @JsonProperty("image_url")
    @Schema(description = "Image URL for speaking context", example = "https://example.com/images/speaking-1.jpg")
    private String imageUrl;
    
    @JsonProperty("question_count")
    @Schema(description = "Number of questions", example = "2")
    private Integer questionCount;
    
    @Schema(description = "Questions in this part")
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
