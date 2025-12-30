package com.us.aivstep.dto.grammar;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.Grammar;
import lombok.Data;

@Data
public class GrammarDetailResponse {
    private Long id;
    private String name;
    private String content;
    private String example;

    @JsonProperty("label")
    private String label;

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
}
