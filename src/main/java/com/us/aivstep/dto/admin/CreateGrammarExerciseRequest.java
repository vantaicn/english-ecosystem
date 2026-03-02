package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.exercise.ExerciseLevel;
import com.us.aivstep.enums.exercise.GrammarExerciseType;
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
public class CreateGrammarExerciseRequest {

    @NotBlank(message = "Question is required")
    private String question;

    @NotBlank(message = "Answer is required")
    private String answer;

    private String extension;

    private String explanation;

    @NotNull(message = "Level is required")
    private ExerciseLevel level;

    @NotNull(message = "Question type is required")
    private GrammarExerciseType questionType;

    private Long topicId;

    private Long grammarId;
}
