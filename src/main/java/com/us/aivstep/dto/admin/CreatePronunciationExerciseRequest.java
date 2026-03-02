package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.exercise.ExerciseLevel;
import com.us.aivstep.enums.exercise.PronunciationExerciseType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CreatePronunciationExerciseRequest {

    @NotBlank(message = "Question is required")
    private String question;

    private String audioUrl;

    @NotBlank(message = "IPA is required")
    private String ipa;

    @NotBlank(message = "Meaning is required")
    private String meaning;

    private Long topicId;

    @NotNull(message = "Level is required")
    private ExerciseLevel level;

    @NotNull(message = "Type is required")
    private PronunciationExerciseType type;

    private Long pronunciationId;
}
