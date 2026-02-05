package com.us.aivstep.dto.vstep;

import com.us.aivstep.entity.VstepListeningPart;
import com.us.aivstep.entity.VstepListeningPartTranscript;
import io.swagger.v3.oas.annotations.media.Schema;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Response DTO for listening part detail.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "Detailed information about a listening part")
public class ListeningPartDetailResponse {

    @Schema(description = "Part ID", example = "1")
    private Long id;

    @Schema(description = "Section ID this part belongs to", example = "1")
    private Long sectionId;

    @Schema(description = "Section skill", example = "L")
    private String sectionSkill;

    @Schema(description = "Part number within the section", example = "1")
    private Integer partNumber;

    @Schema(description = "Audio file path/URL", example = "/audios/listening/part1.mp3")
    private String audio;

    @Schema(description = "Transcript of the audio")
    private String transcript;

    @Schema(description = "Topics covered", example = "daily conversation, booking")
    private String topics;

    @Schema(description = "Number of questions in this part", example = "10")
    private Integer questionCount;

    @Schema(description = "List of multiple choice questions")
    private List<MultipleChoiceQuestionDetailResponse> questions;

    @Schema(description = "Creation timestamp")
    private LocalDateTime createdAt;

    @Schema(description = "Last update timestamp")
    private LocalDateTime updatedAt;

    /**
     * Convert entity to DTO.
     * @param entity the VstepListeningPart entity
     * @param transcriptMap map of transcript IDs to their topics (optional, for resolving paragraph topics)
     */
    public static ListeningPartDetailResponse fromEntity(VstepListeningPart entity, Map<Long, String> transcriptMap) {
        // Combine topics from transcript references
        StringBuilder topicsBuilder = new StringBuilder();
        if (transcriptMap != null) {
            if (entity.getParagraph1() != null && transcriptMap.containsKey(entity.getParagraph1())) {
                topicsBuilder.append(transcriptMap.get(entity.getParagraph1()));
            }
            if (entity.getParagraph2() != null && transcriptMap.containsKey(entity.getParagraph2())) {
                if (topicsBuilder.length() > 0) topicsBuilder.append(", ");
                topicsBuilder.append(transcriptMap.get(entity.getParagraph2()));
            }
            if (entity.getParagraph3() != null && transcriptMap.containsKey(entity.getParagraph3())) {
                if (topicsBuilder.length() > 0) topicsBuilder.append(", ");
                topicsBuilder.append(transcriptMap.get(entity.getParagraph3()));
            }
        }
        String topics = topicsBuilder.toString();
        
        // Convert questions to DTOs
        List<MultipleChoiceQuestionDetailResponse> questionDtos = null;
        if (entity.getQuestions() != null && !entity.getQuestions().isEmpty()) {
            questionDtos = entity.getQuestions().stream()
                    .map(MultipleChoiceQuestionDetailResponse::fromEntity)
                    .collect(Collectors.toList());
        }
        
        return ListeningPartDetailResponse.builder()
                .id(entity.getId())
                .sectionId(entity.getSection().getId())
                .sectionSkill(entity.getSection().getSkill().name())
                .partNumber(entity.getPartNumber() != null ? Integer.parseInt(entity.getPartNumber()) : null)
                .audio(entity.getAudioUrl())
                .transcript(entity.getTranscript())
                .topics(topics.isEmpty() ? null : topics)
                .questionCount(entity.getQuestions() != null ? entity.getQuestions().size() : 0)
                .questions(questionDtos)
                .createdAt(null) // No timestamp fields in entity yet
                .updatedAt(null)
                .build();
    }
    
    /**
     * Convert entity to DTO without transcript map (backward compatibility).
     */
    public static ListeningPartDetailResponse fromEntity(VstepListeningPart entity) {
        return fromEntity(entity, null);
    }
}

