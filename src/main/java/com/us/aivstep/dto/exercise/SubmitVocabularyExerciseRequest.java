package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import lombok.Data;

/**
 * Request DTO for submitting vocabulary exercise answer. Uses vocabulary_id or vocabulary_ids.
 *
 * <p>1. REWRITE_WORD / MULTIPLE_CHOICE: set vocabulary_id, question_type, user_answer.
 *    - user_answer: REWRITE_WORD = English word (e.g. "happy");
 *      MULTIPLE_CHOICE = "A"/"B"/"C"/"D" or the English word.
 *
 * <p>2. MATCH_COLUMNS: set vocabulary_ids, right_column_vocabulary_ids, question_type, user_answer.
 *    - user_answer: JSON array of 4 integers = right indices for left 0,1,2,3.
 *      E.g. "[1, 0, 3, 2]" means left0->right1, left1->right0, left2->right3, left3->right2.
 */
@Data
public class SubmitVocabularyExerciseRequest {

    @JsonProperty("vocabulary_id")
    private Long vocabularyId;

    @JsonProperty("vocabulary_ids")
    private List<Long> vocabularyIds;

    @JsonProperty("right_column_vocabulary_ids")
    private List<Long> rightColumnVocabularyIds;

    @JsonProperty("question_type")
    @NotNull(message = "Question type is required")
    private String questionType;

    @JsonProperty("user_answer")
    @NotNull(message = "User answer is required")
    private String userAnswer;
}
