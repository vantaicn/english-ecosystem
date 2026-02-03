package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

/**
 * Response DTO for vocabulary exercise submission.
 *
 * <p>correct_answer format by question_type:
 * - REWRITE_WORD: English word (e.g. "happy").
 * - MULTIPLE_CHOICE: English word (e.g. "happy").
 * - MATCH_COLUMNS: JSON string of correct word->meaning mapping.
 */
@Data
public class SubmitVocabularyExerciseResponse {

    @JsonProperty("is_correct")
    private Boolean isCorrect;

    @JsonProperty("correct_answer")
    private String correctAnswer;

    private String explanation;
}
