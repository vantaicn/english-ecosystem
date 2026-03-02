package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.exercise.ExerciseLevel;
import com.us.aivstep.enums.exercise.ListeningExerciseType;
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
public class UpdateListeningExerciseRequest {

    private String audioUrl;

    private String transcript;

    private String question;

    private String answer;

    private ExerciseLevel level;

    private Long topicId;

    private ListeningExerciseType questionType;
}
