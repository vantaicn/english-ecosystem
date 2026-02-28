package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.Topic;
import lombok.Data;

/**
 * DTO for topic response.
 */
@Data
public class TopicResponse {
    private Long id;
    private String name;
    private String type;

    @JsonProperty("post_count")
    private long postCount;

    @JsonProperty("interaction_count")
    private long interactionCount;

    @JsonProperty("comment_count")
    private long commentCount;

    /**
     * Creates TopicResponse from Topic entity (counts set separately).
     */
    public static TopicResponse fromEntity(Topic topic) {
        TopicResponse response = new TopicResponse();
        response.setId(topic.getId());
        response.setName(topic.getName());
        response.setType(topic.getType().toString());
        response.setPostCount(0);
        response.setInteractionCount(0);
        response.setCommentCount(0);
        return response;
    }
}
