package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GrammarAnalyzeResponse {

    @JsonProperty("contextual_meaning")
    private String contextualMeaning;

    private List<GrammarItem> grammars;

    private String provider;
    private String model;

    @JsonProperty("tokens_used")
    private Integer tokensUsed;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class GrammarItem {
        private String name;

        @JsonProperty("short_info")
        private String shortInfo;

        private String content;
        private String example;

        @JsonProperty("usage_context")
        private String usageContext;

        @JsonProperty("additional_examples")
        private List<String> additionalExamples;
    }
}
