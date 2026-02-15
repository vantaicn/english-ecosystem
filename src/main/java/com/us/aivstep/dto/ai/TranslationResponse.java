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
public class TranslationResponse {

    private String word;
    private String ipa;

    @JsonProperty("part_of_speech")
    private String partOfSpeech;

    private String meaning;
    private String definition;

    private TranslationExample example;

    @JsonProperty("contextual_meaning")
    private String contextualMeaning;

    @JsonProperty("word_family")
    private List<String> wordFamily;

    private String tips;
    private String level;
    private String provider;
    private String model;

    @JsonProperty("tokens_used")
    private Integer tokensUsed;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class TranslationExample {
        private String sentence;
        private String translation;
    }
}
