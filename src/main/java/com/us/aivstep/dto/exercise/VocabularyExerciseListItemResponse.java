package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

/**
 * Response DTO for a single vocabulary exercise item (generated from vocabularies).
 *
 * <p>1. REWRITE_WORD: question = nghĩa TV, học sinh viết từ TA.
 *    - vocabulary_id, question (meaning), question_type, level. No options.
 *
 * <p>2. MATCH_COLUMNS: 4 từ, một cột TA một cột TV (shuffled).
 *    - vocabulary_ids, left_column (words), right_column (meanings shuffled),
 *    right_column_vocabulary_ids (order of right column for submit).
 *
 * <p>3. MULTIPLE_CHOICE: question = nghĩa TV, 4 choices = từ TA (1 đúng + 3 random).
 *    - vocabulary_id, question (meaning), choices (4 English words), question_type, level.
 */
@Data
public class VocabularyExerciseListItemResponse {

    /**
     * Same as vocabulary_id for REWRITE_WORD and MULTIPLE_CHOICE. For MATCH_COLUMNS may be null.
     */
    private Long id;

    @JsonProperty("vocabulary_id")
    private Long vocabularyId;

    @JsonProperty("vocabulary_ids")
    private List<Long> vocabularyIds;

    /**
     * Question text: nghĩa tiếng Việt (REWRITE_WORD, MULTIPLE_CHOICE). Null for MATCH_COLUMNS.
     */
    private String question;

    @JsonProperty("left_column")
    private List<String> leftColumn;

    @JsonProperty("right_column")
    private List<String> rightColumn;

    @JsonProperty("right_column_vocabulary_ids")
    private List<Long> rightColumnVocabularyIds;

    /**
     * Four English word choices (MULTIPLE_CHOICE only). Null for REWRITE_WORD and MATCH_COLUMNS.
     */
    private List<String> choices;

    @JsonProperty("question_type")
    private String questionType;

    private String level;
}
