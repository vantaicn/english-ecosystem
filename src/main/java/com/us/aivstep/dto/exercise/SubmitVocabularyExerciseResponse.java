package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

/**
 * Response DTO for vocabulary exercise submission.
 *
 * <p>The format of correctAnswer depends on question_type:
 *
 * <p>1. REWRITE_WORD:
 *    - correctAnswer: "happy" (the correct English word)
 *
 * <p>2. MULTIPLE_CHOICE:
 *    - correctAnswer: "A" (the correct choice letter)
 *
 * <p>3. MATCH_COLUMNS:
 *    - correctAnswer: JSON string with correct mappings
 *    Example: "{\"happy\": \"vui vẻ\", \"sad\": \"buồn\", \"angry\": \"tức giận\", \"excited\": \"hào hứng\"}"
 */
@Data
public class SubmitVocabularyExerciseResponse {
    
    @JsonProperty("is_correct")
    private Boolean isCorrect;
    
    @JsonProperty("correct_answer")
    private String correctAnswer; // Format depends on question_type (see class documentation)
    
    private String explanation;
}
