package com.us.aivstep.dto.notebook;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import lombok.Data;

/**
 * Add vocabulary to notebook. Either provide existing vocabulary_id,
 * or provide new vocabulary data (word, meaning, etc.) to create and add.
 */
@Data
public class AddVocabularyToNotebookRequest {

    @JsonProperty("vocabulary_id")
    @Min(value = 1, message = "vocabulary_id must be at least 1")
    private Long vocabularyId;

    @JsonProperty("topic_id")
    @Min(value = 1, message = "topic_id must be at least 1 when provided")
    private Long topicId;

    private String word;
    private String meaning;
    private String definition;

    @JsonProperty("part_of_speech")
    private String partOfSpeech;

    private String ipa;
    private String example;
    private String level;
    private String label;
}
