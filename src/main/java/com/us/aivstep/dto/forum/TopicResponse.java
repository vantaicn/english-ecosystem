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
    
    /**
     * Creates TopicResponse from Topic entity.
     *
     * @param topic the Topic entity
     * @return TopicResponse instance
     */
    public static TopicResponse fromEntity(Topic topic) {
        TopicResponse response = new TopicResponse();
        response.setId(topic.getId());
        response.setName(topic.getName());
        response.setType(topic.getType().toString());
        return response;
    }
}
