package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.exercise.ExerciseLevel;
import com.us.aivstep.enums.exercise.ListeningExerciseType;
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
public class CreateListeningExerciseRequest {

    private String audioUrl;

    @NotBlank(message = "Transcript is required")
    private String transcript;

    private String question;

    private String answer;

    @NotNull(message = "Level is required")
    private ExerciseLevel level;

    private Long topicId;

    @NotNull(message = "Question type is required")
    private ListeningExerciseType questionType;
}
