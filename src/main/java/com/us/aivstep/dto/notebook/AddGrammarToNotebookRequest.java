package com.us.aivstep.dto.notebook;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import lombok.Data;

/**
 * Add grammar to notebook. Either provide existing grammar_id,
 * or provide new grammar data (name, content, etc.) to create and add.
 */
@Data
public class AddGrammarToNotebookRequest {

    @JsonProperty("grammar_id")
    @Min(value = 1, message = "grammar_id must be at least 1")
    private Long grammarId;

    private String name;
    private String content;
    private String example;
    private String label;
}
