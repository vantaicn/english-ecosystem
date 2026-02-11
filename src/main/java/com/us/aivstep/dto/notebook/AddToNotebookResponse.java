package com.us.aivstep.dto.notebook;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class AddToNotebookResponse {

    @JsonProperty("entry_id")
    private Long entryId;

    @JsonProperty("vocabulary_id")
    private Long vocabularyId;

    @JsonProperty("grammar_id")
    private Long grammarId;

    @JsonProperty("created")
    private Boolean created;
}
