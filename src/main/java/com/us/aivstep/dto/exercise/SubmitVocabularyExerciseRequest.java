package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * Request DTO for submitting vocabulary exercise answer.
 *
 * <p>The format of userAnswer depends on question_type:
 *
 * <p>1. REWRITE_WORD:
 *    - userAnswer: "happy" (just the English word)
 *    Example: {"vocabulary_exercise_id": 1, "user_answer": "happy"}
 *
 * <p>2. MULTIPLE_CHOICE:
 *    - userAnswer: "A", "B", "C", or "D" (single letter)
 *    Example: {"vocabulary_exercise_id": 12, "user_answer": "A"}
 *
 * <p>3. MATCH_COLUMNS:
 *    - userAnswer: JSON string with mappings (MUST be a string, not a JSON object)
 *    - Format: Map each English word from question array to its Vietnamese meaning
 *    Example request body:
 *    {
 *      "vocabulary_exercise_id": 9,
 *      "user_answer": "{\"happy\": \"vui vẻ\", \"sad\": \"buồn\", \"angry\": \"tức giận\", \"excited\": \"hào hứng\"}"
 *    }
 *
 * <p>Important:
 *    - The user_answer field contains a JSON STRING (with escaped quotes), not a JSON object
 *    - If using JavaScript: JSON.stringify({happy: "vui vẻ", sad: "buồn", ...})
 *    - If using Postman/curl: The entire mapping must be in quotes with escaped quotes inside
 *
 * <p>Example with actual request (what you send):
 *    {
 *      "vocabulary_exercise_id": 9,
 *      "user_answer": "{\"happy\": \"vui vẻ\", \"sad\": \"buồn\", \"angry\": \"tức giận\", \"excited\": \"hào hứng\"}"
 *    }
 */
@Data
public class SubmitVocabularyExerciseRequest {

    @JsonProperty("vocabulary_exercise_id")
    @NotNull(message = "Vocabulary exercise ID is required")
    @Min(value = 1, message = "Vocabulary exercise ID must be at least 1")
    private Long vocabularyExerciseId;

    @JsonProperty("user_answer")
    @NotNull(message = "User answer is required")
    private String userAnswer; // Format depends on question_type (see class documentation)
}
