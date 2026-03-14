package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.TOPIC_ALREADY_EXISTS;
import static com.us.aivstep.constant.Message.TOPIC_NOT_FOUND;

import com.us.aivstep.dto.forum.CreateTopicRequest;
import com.us.aivstep.dto.forum.TopicListResponse;
import com.us.aivstep.dto.forum.TopicResponse;
import com.us.aivstep.dto.forum.UpdateTopicRequest;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.enums.forum.CommentStatus;
import com.us.aivstep.enums.forum.TopicType;
import com.us.aivstep.repository.PostRepository;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.repository.UserCommentRepository;
import com.us.aivstep.repository.UserPostInteractionRepository;
import com.us.aivstep.service.TopicService;
import java.util.Collections;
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
    private final PostRepository postRepository;
    private final UserPostInteractionRepository userPostInteractionRepository;
    private final UserCommentRepository userCommentRepository;

    @Autowired
    public TopicServiceImpl(TopicRepository topicRepository,
                            PostRepository postRepository,
                            UserPostInteractionRepository userPostInteractionRepository,
                            UserCommentRepository userCommentRepository) {
        this.topicRepository = topicRepository;
        this.postRepository = postRepository;
        this.userPostInteractionRepository = userPostInteractionRepository;
        this.userCommentRepository = userCommentRepository;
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
     * Lists all topics with pagination. Admin API: only type = POST, with per-topic and overall
     * totals (post count, interaction count, comment count).
     *
     * @param page page number (1-based)
     * @param size page size
     * @return TopicListResponse with paginated POST topics and counts
     */
    @Override
    @Transactional(readOnly = true)
    public TopicListResponse listTopics(Integer page, Integer size) {
        int zeroBasedPage = Math.max(0, page - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, size);

        Page<Topic> topicPage = topicRepository.findByType(TopicType.POST, pageable);
        List<Topic> topics = topicPage.getContent();

        List<TopicResponse> topicResponses = topics.stream()
            .map(TopicResponse::fromEntity)
            .collect(Collectors.toList());

        // Per-topic counts
        for (int i = 0; i < topics.size(); i++) {
            Topic t = topics.get(i);
            long postCount = postRepository.countByTopicId(t.getId());
            List<Long> postIds = postRepository.findPostIdsByTopicIdIn(Collections.singletonList(t.getId()));
            long interactionCount = postIds.isEmpty() ? 0 : userPostInteractionRepository.countById_PostIdIn(postIds);
            long commentCount = postIds.isEmpty() ? 0
                : userCommentRepository.countByPostIdInAndStatus(postIds, CommentStatus.PUBLISHED);
            topicResponses.get(i).setPostCount(postCount);
            topicResponses.get(i).setInteractionCount(interactionCount);
            topicResponses.get(i).setCommentCount(commentCount);
        }

        // Overall totals (all POST topics in system, not just current page)
        List<Long> allPostTopicIds = topicRepository.findByType(TopicType.POST).stream()
            .map(Topic::getId)
            .collect(Collectors.toList());
        long totalPosts = allPostTopicIds.isEmpty() ? 0 : postRepository.countByTopicIdIn(allPostTopicIds);
        List<Long> allPostIds = allPostTopicIds.isEmpty() ? Collections.emptyList() : postRepository.findPostIdsByTopicIdIn(allPostTopicIds);
        long totalInteractions = allPostIds.isEmpty() ? 0 : userPostInteractionRepository.countById_PostIdIn(allPostIds);
        long totalComments = allPostIds.isEmpty() ? 0
                : userCommentRepository.countByPostIdInAndStatus(allPostIds, CommentStatus.PUBLISHED);

        return TopicListResponse.fromTopicsWithPaginationAndTotals(
            topicResponses,
            (int) topicPage.getTotalElements(),
            topicPage.getTotalPages(),
            topicPage.getNumber() + 1,
            topicPage.getSize(),
            totalPosts,
            totalInteractions,
            totalComments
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

