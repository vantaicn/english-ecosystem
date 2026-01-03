package com.us.aivstep.dto.vocabulary;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.LearnVocabularyHistory;
import com.us.aivstep.entity.Vocabulary;
import java.util.Date;
import lombok.Data;

@Data
public class VocabularyDetailResponse {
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

    /**
     * Creates a VocabularyDetailResponse from a Vocabulary entity.
     *
     * @param vocabulary the vocabulary entity
     * @return the detail response
     */
    public static VocabularyDetailResponse fromEntity(Vocabulary vocabulary) {
        VocabularyDetailResponse response = new VocabularyDetailResponse();
        response.setId(vocabulary.getId());
        response.setPartOfSpeech(vocabulary.getPartOfSpeech());
        response.setIpa(vocabulary.getIpa());
        response.setWord(vocabulary.getWord());
        response.setMeaning(vocabulary.getMeaning());
        response.setDefinition(vocabulary.getDefinition());
        response.setExample(vocabulary.getExample());
        if (vocabulary.getLevel() != null) {
            response.setLevel(vocabulary.getLevel().toString());
        }
        if (vocabulary.getLabel() != null) {
            response.setLabel(vocabulary.getLabel().toString());
        }
        response.setTopicId(vocabulary.getTopicId());
        return response;
    }

    /**
     * Creates a VocabularyDetailResponse from a Vocabulary entity and learning history.
     *
     * @param vocabulary the vocabulary entity
     * @param history    the learning history (can be null)
     * @return the detail response
     */
    public static VocabularyDetailResponse fromEntity(Vocabulary vocabulary, LearnVocabularyHistory history) {
        VocabularyDetailResponse response = fromEntity(vocabulary);
        if (history != null) {
            response.setLearnedAt(history.getLearnedAt());
            response.setNextReviewAt(history.getNextReviewAt());
        }
        return response;
    }
}
