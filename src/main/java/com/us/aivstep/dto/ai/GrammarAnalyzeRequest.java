package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GrammarAnalyzeRequest {

    @NotBlank(message = "highlighted_text is required")
    @JsonProperty("highlighted_text")
    private String highlightedText;

    @NotBlank(message = "full_passage_context is required")
    @JsonProperty("full_passage_context")
    private String fullPassageContext;
}
