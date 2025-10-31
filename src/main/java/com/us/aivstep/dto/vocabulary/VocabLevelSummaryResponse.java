package com.us.aivstep.dto.vocabulary;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

@Data
public class VocabLevelSummaryResponse {
    private List<VocabLevelSummary> levels;

    @Data
    public static class VocabLevelSummary {
        private String level;

        @JsonProperty("topic_count")
        private Integer topicCount;

        @JsonProperty("completed")
        private Integer completed; // total learned words across the level

        private List<VocabTopicSummary> topics;
    }

    @Data
    public static class VocabTopicSummary {
        @JsonProperty("topic_id")
        private Long topicId;

        @JsonProperty("topic_name")
        private String topicName;

        @JsonProperty("word_count")
        private Long wordCount;

        @JsonProperty("learned_count")
        private Long learnedCount;
    }
}


