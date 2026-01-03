package com.us.aivstep.dto.grammar;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.Grammar;
import com.us.aivstep.entity.LearnGrammarHistory;
import java.util.Date;
import lombok.Data;

@Data
public class GrammarDetailResponse {
    private Long id;
    private String name;
    private String content;
    private String example;

    @JsonProperty("label")
    private String label;

    @JsonProperty("learned_at")
    private Date learnedAt;

    @JsonProperty("next_review_at")
    private Date nextReviewAt;

    /**
     * Creates a GrammarDetailResponse from a Grammar entity.
     *
     * @param grammar the grammar entity
     * @return the detail response
     */
    public static GrammarDetailResponse fromEntity(Grammar grammar) {
        GrammarDetailResponse response = new GrammarDetailResponse();
        response.setId(grammar.getId());
        response.setName(grammar.getName());
        response.setContent(grammar.getContent());
        response.setExample(grammar.getExample());
        if (grammar.getLabel() != null) {
            response.setLabel(grammar.getLabel().toString());
        }
        return response;
    }

    /**
     * Creates a GrammarDetailResponse from a Grammar entity and learning history.
     *
     * @param grammar the grammar entity
     * @param history the learning history (can be null)
     * @return the detail response
     */
    public static GrammarDetailResponse fromEntity(Grammar grammar, LearnGrammarHistory history) {
        GrammarDetailResponse response = fromEntity(grammar);
        if (history != null) {
            response.setLearnedAt(history.getLearnedAt());
            response.setNextReviewAt(history.getNextReviewAt());
        }
        return response;
    }
}
