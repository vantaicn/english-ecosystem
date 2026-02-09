package com.us.aivstep.service;

import com.us.aivstep.dto.forum.CreateTopicRequest;
import com.us.aivstep.dto.forum.TopicListResponse;
import com.us.aivstep.dto.forum.TopicResponse;
import com.us.aivstep.dto.forum.UpdateTopicRequest;
import com.us.aivstep.enums.forum.TopicType;

/**
 * Service interface for topic operations.
 */
public interface TopicService {

    /**
     * Lists all topics (all types, no pagination).
     *
     * @return TopicListResponse with all topics
     */
    TopicListResponse listAllTopics();

    /**
     * Lists all topics of the given type (no pagination).
     *
     * @param type topic type (VOCABULARY, POST, QUESTION, EXERCISE)
     * @return TopicListResponse with all topics of that type
     */
    TopicListResponse listTopicsByType(TopicType type);

    /**
     * Lists all topics with pagination.
     *
     * @param page page number (1-based)
     * @param size page size
     * @return TopicListResponse with paginated topics
     */
    TopicListResponse listTopics(Integer page, Integer size);
    
    /**
     * Creates a new topic.
     *
     * @param request the create topic request
     * @return TopicResponse with created topic information
     */
    TopicResponse addTopic(CreateTopicRequest request);
    
    /**
     * Updates an existing topic.
     *
     * @param topicId the topic ID
     * @param request the update topic request
     * @return TopicResponse with updated topic information
     */
    TopicResponse editTopic(Long topicId, UpdateTopicRequest request);
    
    /**
     * Deletes a topic by ID.
     *
     * @param topicId the topic ID
     */
    void deleteTopic(Long topicId);
}

