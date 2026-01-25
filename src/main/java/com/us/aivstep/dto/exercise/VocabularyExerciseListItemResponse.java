package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

/**
 * Response DTO for a single vocabulary exercise item in the list.
 *
 * <p>Note: The structure of question, answer, and options varies by question_type:
 *
 * <p>1. REWRITE_WORD:
 *    - question: "Từ tiếng Anh của 'vui vẻ' là gì?"
 *    - answer: "happy" (not shown in list, only in detail/submit)
 *    - options: null
 *
 * <p>2. MULTIPLE_CHOICE:
 *    - question: "What is the meaning of 'happy' in Vietnamese?"
 *    - answer: "A" (not shown in list, only in detail/submit)
 *    - options: ["vui vẻ", "buồn", "tức giận", "sợ hãi"] (parsed from JSON string)
 *
 * <p>3. MATCH_COLUMNS:
 *    - question: ["happy", "sad", "angry", "excited"] (parsed from JSON string)
 *    - answer: {"happy": "vui vẻ", "sad": "buồn", ...} (not shown in list, only in detail/submit)
 *    - options: ["vui vẻ", "buồn", "tức giận", "hào hứng", "sợ hãi"] (parsed from JSON string)
 */
@Data
public class VocabularyExerciseListItemResponse {
    private Long id;
    
    /**
     * Question content. Format depends on question_type:
     * - REWRITE_WORD: {@code String} (Vietnamese question)
     * - MULTIPLE_CHOICE: {@code String} (English question)
     * - MATCH_COLUMNS: {@code List<String>} (left column words)
     */
    private Object question; // Can be String or List&lt;String&gt;
    
    /**
     * Options for MULTIPLE_CHOICE and MATCH_COLUMNS.
     * - MULTIPLE_CHOICE: List of 4 answer choices
     * - MATCH_COLUMNS: List of right column options
     * - REWRITE_WORD: null
     */
    private List<String> options;
    
    @JsonProperty("question_type")
    private String questionType;
    
    @JsonProperty("level")
    private String level;
}
