package com.us.aivstep.dto.vocabulary;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Date;
import lombok.Data;

@Data
public class VocabularyListItemResponse {
    private Long id;

    @JsonProperty("part_of_speech")
    private String partOfSpeech;

    private String ipa;
    private String word;
    private String meaning;
    private String definition;
    private String example;
    private String level;
    private String label;

    @JsonProperty("topic_id")
    private Long topicId;

    @JsonProperty("learned_at")
    private Date learnedAt;

    @JsonProperty("next_review_at")
    private Date nextReviewAt;
}

