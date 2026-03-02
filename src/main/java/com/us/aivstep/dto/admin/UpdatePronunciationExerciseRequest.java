package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.exercise.ExerciseLevel;
import com.us.aivstep.enums.exercise.PronunciationExerciseType;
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
public class UpdatePronunciationExerciseRequest {

    private String question;

    private String audioUrl;

    private String ipa;

    private String meaning;

    private Long topicId;

    private ExerciseLevel level;

    private PronunciationExerciseType type;

    private Long pronunciationId;
}
