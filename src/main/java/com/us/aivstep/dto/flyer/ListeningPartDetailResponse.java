package com.us.aivstep.dto.flyer;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.FlyerListeningPart;
import io.swagger.v3.oas.annotations.media.Schema;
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
@Schema(description = "Flyer listening part detail")
public class ListeningPartDetailResponse {
    
    @Schema(description = "Part ID", example = "1")
    private Long id;
    
    @JsonProperty("part_number")
    @Schema(description = "Part number", example = "1")
    private String partNumber;
    
    @JsonProperty("audio_url")
    @Schema(description = "Audio URL", example = "https://example.com/audio/listening-part-1.mp3")
    private String audioUrl;
    
    @Schema(description = "Part content/instructions", example = "Listen and draw lines.")
    private String content;
    
    @Schema(description = "Audio transcript", example = "Man: Hello, can you tell me...")
    private String transcript;
    
    @JsonProperty("image_url")
    @Schema(description = "Image URL", example = "https://example.com/images/listening-1.jpg")
    private String imageUrl;
    
    @JsonProperty("question_count")
    @Schema(description = "Number of questions", example = "5")
    private Integer questionCount;
    
    @Schema(description = "Questions in this part")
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
