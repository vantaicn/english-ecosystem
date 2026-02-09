package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.TOPIC_ALREADY_EXISTS;
import static com.us.aivstep.constant.Message.TOPIC_NOT_FOUND;

import com.us.aivstep.dto.forum.CreateTopicRequest;
import com.us.aivstep.dto.forum.TopicListResponse;
import com.us.aivstep.dto.forum.TopicResponse;
import com.us.aivstep.dto.forum.UpdateTopicRequest;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.enums.forum.TopicType;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.service.TopicService;
import java.util.List;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of TopicService for topic operations.
 */
@Service
public class TopicServiceImpl implements TopicService {

    private final TopicRepository topicRepository;

    @Autowired
    public TopicServiceImpl(TopicRepository topicRepository) {
        this.topicRepository = topicRepository;
    }

    /**
     * Lists all topics (all types, no pagination).
     *
     * @return TopicListResponse with all topics
     */
    @Override
    @Transactional(readOnly = true)
    public TopicListResponse listAllTopics() {
        List<Topic> topics = topicRepository.findAll();
        List<TopicResponse> topicResponses = topics.stream()
            .map(TopicResponse::fromEntity)
            .collect(Collectors.toList());
        return TopicListResponse.fromTopics(topicResponses);
    }

    /**
     * Lists all topics of the given type (no pagination).
     *
     * @param type topic type
     * @return TopicListResponse with all topics of that type
     */
    @Override
    @Transactional(readOnly = true)
    public TopicListResponse listTopicsByType(TopicType type) {
        List<Topic> topics = topicRepository.findByType(type);
        List<TopicResponse> topicResponses = topics.stream()
            .map(TopicResponse::fromEntity)
            .collect(Collectors.toList());
        return TopicListResponse.fromTopics(topicResponses);
    }

    /**
     * Lists all topics with pagination.
     *
     * @param page page number (1-based)
     * @param size page size
     * @return TopicListResponse with paginated topics
     */
    @Override
    @Transactional(readOnly = true)
    public TopicListResponse listTopics(Integer page, Integer size) {
        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, page - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, size);

        Page<Topic> topicPage = topicRepository.findAll(pageable);
        List<TopicResponse> topicResponses = topicPage.getContent().stream()
            .map(TopicResponse::fromEntity)
            .collect(Collectors.toList());

        return TopicListResponse.fromTopicsWithPagination(
            topicResponses,
            (int) topicPage.getTotalElements(),
            topicPage.getTotalPages(),
            topicPage.getNumber() + 1, // Convert back to 1-based for response
            topicPage.getSize()
        );
    }

    /**
     * Creates a new topic.
     *
     * @param request the create topic request
     * @return TopicResponse with created topic information
     */
    @Override
    @Transactional
    public TopicResponse addTopic(CreateTopicRequest request) {
        // Check if topic with same name and type already exists
        List<Topic> existingTopics = topicRepository.findByType(request.getType());
        boolean exists = existingTopics.stream()
            .anyMatch(topic -> topic.getName().equalsIgnoreCase(request.getName()));

        if (exists) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, TOPIC_ALREADY_EXISTS);
        }

        // Create new topic
        Topic topic = Topic.builder()
            .name(request.getName())
            .type(request.getType())
            .build();

        Topic savedTopic = topicRepository.save(topic);
        return TopicResponse.fromEntity(savedTopic);
    }

    /**
     * Updates an existing topic.
     *
     * @param topicId the topic ID
     * @param request the update topic request
     * @return TopicResponse with updated topic information
     */
    @Override
    @Transactional
    public TopicResponse editTopic(Long topicId, UpdateTopicRequest request) {
        // Find topic
        Topic topic = topicRepository.findById(topicId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, TOPIC_NOT_FOUND));

        // Check if another topic with same name and type already exists
        List<Topic> existingTopics = topicRepository.findByType(request.getType());
        boolean exists = existingTopics.stream()
            .anyMatch(t -> !t.getId().equals(topicId) 
                && t.getName().equalsIgnoreCase(request.getName()));

        if (exists) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, TOPIC_ALREADY_EXISTS);
        }

        // Update topic
        topic.setName(request.getName());
        topic.setType(request.getType());

        Topic updatedTopic = topicRepository.save(topic);
        return TopicResponse.fromEntity(updatedTopic);
    }

    /**
     * Deletes a topic by ID.
     *
     * @param topicId the topic ID
     */
    @Override
    @Transactional
    public void deleteTopic(Long topicId) {
        // Verify topic exists
        Topic topic = topicRepository.findById(topicId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, TOPIC_NOT_FOUND));

        topicRepository.delete(topic);
    }
}

