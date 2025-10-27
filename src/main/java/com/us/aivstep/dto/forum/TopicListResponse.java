package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

/**
 * DTO for topic list response.
 */
@Data
public class TopicListResponse {
    
    @JsonProperty("topics")
    private List<TopicResponse> topics;
    
    @JsonProperty("total_topics")
    private Integer totalTopics;
    
    /**
     * Creates TopicListResponse from list of topics.
     *
     * @param topics list of topics
     * @return TopicListResponse instance
     */
    public static TopicListResponse fromTopics(List<TopicResponse> topics) {
        TopicListResponse response = new TopicListResponse();
        response.setTopics(topics);
        response.setTotalTopics(topics.size());
        return response;
    }
}
