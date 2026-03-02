package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.exercise.ExerciseLevel;
import com.us.aivstep.enums.exercise.GrammarExerciseType;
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
public class UpdateGrammarExerciseRequest {

    private String question;

    private String answer;

    private String extension;

    private String explanation;

    private ExerciseLevel level;

    private GrammarExerciseType questionType;

    private Long topicId;

    private Long grammarId;
}
