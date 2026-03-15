package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.COMMENT_NOT_FOUND;
import static com.us.aivstep.constant.Message.POST_NOT_FOUND;
import static com.us.aivstep.constant.Message.POST_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.POST_DELETE_FORBIDDEN;
import static com.us.aivstep.constant.Message.USER_NOT_FOUND;

import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.config.AiServiceProperties;
import com.us.aivstep.dto.ai.ContentModerationRequest;
import com.us.aivstep.dto.ai.ContentModerationResponse;
import com.us.aivstep.dto.forum.CommentListResponse;
import com.us.aivstep.dto.forum.CommentResponse;
import com.us.aivstep.dto.forum.CreateCommentRequest;
import com.us.aivstep.dto.forum.CreatePostRequest;
import com.us.aivstep.dto.forum.InteractionRequest;
import com.us.aivstep.dto.forum.InteractionResponse;
import com.us.aivstep.dto.forum.PostDetailResponse;
import com.us.aivstep.dto.forum.PostFilterRequest;
import com.us.aivstep.dto.forum.PostFilterResponse;
import com.us.aivstep.dto.forum.PostResponse;
import com.us.aivstep.dto.forum.TopicListResponse;
import com.us.aivstep.dto.forum.TopicResponse;
import com.us.aivstep.dto.forum.UpdateCommentRequest;
import com.us.aivstep.dto.forum.UpdatePostRequest;
import com.us.aivstep.entity.Post;
import com.us.aivstep.entity.Topic;
import com.us.aivstep.entity.User;
import com.us.aivstep.entity.UserComment;
import com.us.aivstep.entity.UserCommentInteraction;
import com.us.aivstep.entity.UserCommentInteractionKey;
import com.us.aivstep.entity.UserPostInteraction;
import com.us.aivstep.entity.UserPostInteractionKey;
import com.us.aivstep.enums.forum.CommentStatus;
import com.us.aivstep.enums.forum.InteractionType;
import com.us.aivstep.enums.forum.PostStatus;
import com.us.aivstep.enums.forum.TopicType;
import com.us.aivstep.entity.Notification;
import com.us.aivstep.enums.forum.NotificationType;
import com.us.aivstep.repository.PostRepository;
import com.us.aivstep.repository.TopicRepository;
import com.us.aivstep.repository.UserCommentInteractionRepository;
import com.us.aivstep.repository.UserCommentRepository;
import com.us.aivstep.repository.UserPostInteractionRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.ForumService;
import com.us.aivstep.service.NotificationService;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of ForumService for forum operations.
 */
@Service
public class ForumServiceImpl implements ForumService {

    private final PostRepository postRepository;
    private final UserRepository userRepository;
    private final UserCommentRepository userCommentRepository;
    private final UserPostInteractionRepository userPostInteractionRepository;
    private final UserCommentInteractionRepository userCommentInteractionRepository;
    private final TopicRepository topicRepository;
    private final AiServiceClient aiServiceClient;
    private final AiServiceProperties aiServiceProperties;
    private final NotificationService notificationService;

    @Autowired
    public ForumServiceImpl(
        PostRepository postRepository,
        UserRepository userRepository,
        UserCommentRepository userCommentRepository,
        UserPostInteractionRepository userPostInteractionRepository,
        UserCommentInteractionRepository userCommentInteractionRepository,
        TopicRepository topicRepository,
        AiServiceClient aiServiceClient,
        AiServiceProperties aiServiceProperties,
        NotificationService notificationService) {
        this.postRepository = postRepository;
        this.userRepository = userRepository;
        this.userCommentRepository = userCommentRepository;
        this.userPostInteractionRepository = userPostInteractionRepository;
        this.userCommentInteractionRepository = userCommentInteractionRepository;
        this.topicRepository = topicRepository;
        this.aiServiceClient = aiServiceClient;
        this.aiServiceProperties = aiServiceProperties;
        this.notificationService = notificationService;
    }

    /**
     * Sends a forum notification to a user (saved and pushed via WebSocket).
     *
     * @param userId  the recipient user ID
     * @param title   the notification title
     * @param message the notification message
     * @param url     optional URL (e.g. link to post), may be null
     */
    private void sendForumNotification(Long userId, String title, String message, String url) {
        Notification notification = Notification.builder()
            .userId(userId)
            .title(title != null ? title : "")
            .message(message != null ? message : "")
            .url(url)
            .type(NotificationType.FORUM)
            .build();
        notificationService.createAndSendNotification(notification);
    }

    /**
     * Creates a new post and automatically submits it for AI moderation.
     *
     * @param request  the create post request
     * @param authorId the ID of the author
     * @return Map containing post info and AI moderation result
     */
    @Override
    @Transactional
    public Map<String, Object> createPost(CreatePostRequest request, Long authorId) {
        // Generate slug if not provided
        String slug = request.getSlug();
        if (slug == null || slug.trim().isEmpty()) {
            slug = generateSlug(request.getContent());
        }

        // Ensure slug is unique
        slug = ensureUniqueSlug(slug);

        // Create new post
        Post post = Post.builder()
            .title(request.getTitle())
            .content(request.getContent())
            .topicId(request.getTopicId())
            .authorId(authorId)
            .status(PostStatus.DRAFT)
            .likeCount(0)
            .dislikeCount(0)
            .commentCount(0)
            .viewCount(0)
            .slug(slug)
            .build();

        Post savedPost = postRepository.save(post);
        User author = userRepository.findById(authorId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
        savedPost.setAuthor(author);

        // --- AI Moderation ---
        Map<String, Object> result = new HashMap<>();

        try {
            ContentModerationRequest aiRequest = ContentModerationRequest.builder()
                .postId(savedPost.getId())
                .title(savedPost.getTitle())
                .content(savedPost.getContent())
                .temperature(0.1)
                .build();

            ContentModerationResponse aiResponse = aiServiceClient.callWithFallback(
                "content_moderation", provider -> {
                    aiRequest.setProvider(provider);
                    return aiServiceClient.moderateContent(aiRequest);
                });

            if (Boolean.TRUE.equals(aiResponse.getMandatoryViolation())) {
                savedPost.setStatus(PostStatus.REJECTED);
                postRepository.save(savedPost);
                result.put("moderation_status", "REJECTED");
                result.put("moderation_message", "ai.moderation.auto.rejected");
            } else if (Boolean.TRUE.equals(aiResponse.getApproved())) {
                savedPost.setStatus(PostStatus.PUBLISHED);
                postRepository.save(savedPost);
                sendForumNotification(
                    savedPost.getAuthorId(),
                    "Bài đăng đã được duyệt",
                    "Bài đăng \"" + savedPost.getTitle() + "\" của bạn đã được phê duyệt.",
                    "/forum/" + savedPost.getId()
                );
                result.put("moderation_status", "PUBLISHED");
                result.put("moderation_message", "ai.moderation.auto.approved");
            } else {
                result.put("moderation_status", "DRAFT");
                result.put("moderation_message", "ai.moderation.needs.review");
            }

            result.put("approved", aiResponse.getApproved());
            result.put("mandatory_violation", aiResponse.getMandatoryViolation());
            result.put("pass_rate", aiResponse.getPassRate());
            result.put("passed_criteria", aiResponse.getPassedCriteria());
            result.put("total_criteria", aiResponse.getTotalCriteria());
            result.put("criteria_results", aiResponse.getCriteriaResults());
            result.put("summary", aiResponse.getSummary());
            result.put("tokens_used", aiResponse.getTokensUsed());
            result.put("provider", aiResponse.getProvider());
            result.put("model", aiResponse.getModel());

        } catch (Exception e) {
            // AI service unavailable → keep DRAFT, admin reviews manually
            result.put("moderation_status", "DRAFT");
            result.put("moderation_message", "ai.moderation.failed");
            result.put("moderation_error",
                "AI moderation service unavailable, post will be reviewed by admin");
        }

        PostResponse postResponse = PostResponse.fromEntity(savedPost);
        postResponse.setCommentCount((int) userCommentRepository.countByPostIdAndStatus(savedPost.getId(), CommentStatus.PUBLISHED));
        result.put("post", postResponse);

        return result;
    }

    @Override
    @Transactional
    public PostResponse updatePost(Long postId, UpdatePostRequest request, Long userId) {
        Post post = postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        if (!post.getAuthorId().equals(userId)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, POST_DELETE_FORBIDDEN);
        }

        post.setTitle(request.getTitle());
        post.setContent(request.getContent());
        post.setTopicId(request.getTopicId());
        if (request.getSlug() != null && !request.getSlug().trim().isEmpty()) {
            post.setSlug(ensureUniqueSlugExcluding(request.getSlug().trim(), postId));
        }

        Post updatedPost = postRepository.save(post);
        if (updatedPost.getAuthor() == null) {
            User author = userRepository.findById(updatedPost.getAuthorId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
            updatedPost.setAuthor(author);
        }
        PostResponse postResponse = PostResponse.fromEntity(updatedPost);
        postResponse.setCommentCount((int) userCommentRepository.countByPostIdAndStatus(updatedPost.getId(), CommentStatus.PUBLISHED));
        return postResponse;
    }

    /**
     * Retrieves post details by ID.
     *
     * @param postId the post ID
     * @return PostDetailResponse with post details and comments
     */
    @Override
    @Transactional
    public PostDetailResponse getPostDetail(Long postId, Long userId) {
        Post post = postRepository.findPostWithDetails(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Increment view count only for published posts
        if (post.getStatus() == PostStatus.PUBLISHED) {
            postRepository.incrementViewCount(postId);
        }

        PostDetailResponse response = PostDetailResponse.fromEntity(post);
        response.setCommentCount((int) userCommentRepository.countByPostIdAndStatus(postId, CommentStatus.PUBLISHED));
        if (userId != null) {
            userPostInteractionRepository.findByPostIdAndUserId(postId, userId)
                .ifPresent(interaction -> response.setUserInteraction(interaction.getType()));
        }
        return response;
    }

    /**
     * Retrieves post by slug.
     *
     * @param slug the post slug
     * @return PostDetailResponse with post details and comments
     */
    @Override
    @Transactional
    public PostDetailResponse getPostBySlug(String slug, Long userId) {
        Post post = postRepository.findBySlug(slug)
            .filter(p -> p.getStatus() == PostStatus.PUBLISHED)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Increment view count
        postRepository.incrementViewCount(post.getId());

        PostDetailResponse response = PostDetailResponse.fromEntity(post);
        response.setCommentCount((int) userCommentRepository.countByPostIdAndStatus(post.getId(), CommentStatus.PUBLISHED));
        if (userId != null) {
            userPostInteractionRepository.findByPostIdAndUserId(post.getId(), userId)
                .ifPresent(interaction -> response.setUserInteraction(interaction.getType()));
        }
        return response;
    }

    /**
     * Generates a slug from content.
     *
     * @param content the post content
     * @return generated slug
     */
    private String generateSlug(String content) {
        // Take first 50 characters, convert to lowercase, replace spaces with hyphens
        String slug = content.substring(0, Math.min(50, content.length()))
            .toLowerCase()
            .replaceAll("[^a-z0-9\\s]", "")
            .replaceAll("\\s+", "-")
            .trim();

        // Remove trailing hyphens
        while (slug.endsWith("-")) {
            slug = slug.substring(0, slug.length() - 1);
        }

        return slug;
    }

    /**
     * Ensures the slug is unique by appending a UUID if necessary.
     *
     * @param slug the original slug
     * @return unique slug
     */
    private String ensureUniqueSlug(String slug) {
        String originalSlug = slug;
        int counter = 1;

        while (postRepository.existsBySlug(slug)) {
            slug = originalSlug + "-" + counter;
            counter++;
        }

        return slug;
    }

    private String ensureUniqueSlugExcluding(String slug, Long excludePostId) {
        String originalSlug = slug;
        int counter = 1;
        while (postRepository.existsBySlugAndIdNot(slug, excludePostId)) {
            slug = originalSlug + "-" + counter;
            counter++;
        }
        return slug;
    }

    /**
     * Creates a new comment.
     *
     * @param request  the create comment request
     * @param authorId the ID of the author
     * @return CommentResponse with created comment information
     */
    @Override
    @Transactional
    public CommentResponse createComment(CreateCommentRequest request, Long authorId) {
        // Verify post exists
        Post post = postRepository.findById(request.getPostId())
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Verify author exists
        User author = userRepository.findById(authorId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));

        // If it's a reply, verify parent comment exists
        if (request.getParentCommentId() != null) {
            UserComment parentComment = userCommentRepository.findById(request.getParentCommentId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

            // Verify parent comment belongs to the same post
            if (!parentComment.getPostId().equals(request.getPostId())) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Parent comment does not belong to the specified post");
            }
        }

        // Create new comment
        UserComment comment = UserComment.builder()
            .content(request.getContent())
            .authorId(authorId)
            .postId(request.getPostId())
            .parentCommentId(request.getParentCommentId())
            .status(CommentStatus.PUBLISHED)
            .likeCount(0)
            .dislikeCount(0)
            .build();

        UserComment savedComment = userCommentRepository.save(comment);
        savedComment.setAuthor(author);

        // Update post comment count
        post.setCommentCount(post.getCommentCount() + 1);
        postRepository.save(post);

        // Notify post author when someone comments on their post (do not notify self)
        if (!post.getAuthorId().equals(authorId)) {
            String commenterName = author.getFullname() != null ? author.getFullname() : "Một người dùng";
            String postUrl = "/forum/" + post.getId();
            String title = request.getParentCommentId() != null ? "Có phản hồi trong bài viết của bạn" : "Có bình luận mới trong bài viết";
            String message = request.getParentCommentId() != null
                ? commenterName + " đã phản hồi trong bài viết \"" + post.getTitle() + "\" của bạn."
                : commenterName + " đã bình luận vào bài viết \"" + post.getTitle() + "\" của bạn.";
            sendForumNotification(post.getAuthorId(), title, message, postUrl);
        }

        // Notify parent comment author when someone replies (do not notify self)
        if (request.getParentCommentId() != null) {
            userCommentRepository.findById(request.getParentCommentId()).ifPresent(parentComment -> {
                if (!parentComment.getAuthorId().equals(authorId)) {
                    String replierName = author.getFullname() != null ? author.getFullname() : "Một người dùng";
                    String postUrl = "/forum/" + post.getId();
                    sendForumNotification(
                        parentComment.getAuthorId(),
                        "Có phản hồi bình luận",
                        replierName + " đã phản hồi bình luận của bạn.",
                        postUrl
                    );
                }
            });
        }

        return CommentResponse.fromEntity(savedComment);
    }

    /**
     * Updates a comment.
     *
     * @param commentId the comment ID
     * @param request   the update comment request
     * @param authorId  the ID of the author
     * @return CommentResponse with updated comment information
     */
    @Override
    @Transactional
    public CommentResponse updateComment(Long commentId, UpdateCommentRequest request, Long authorId) {
        // Find comment and verify ownership
        UserComment comment = userCommentRepository.findByIdAndAuthorId(commentId, authorId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

        // Update comment content
        comment.setContent(request.getContent());

        UserComment updatedComment = userCommentRepository.save(comment);
        return CommentResponse.fromEntity(updatedComment);
    }

    @Override
    @Transactional
    public CommentResponse deleteMyComment(Long commentId, Long userId) {
        UserComment comment = userCommentRepository.findByIdAndAuthorId(commentId, userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

        comment.setStatus(CommentStatus.DELETED);
        UserComment updatedComment = userCommentRepository.save(comment);
        Post post = postRepository.findById(comment.getPostId()).orElse(null);
        if (post != null && post.getCommentCount() != null && post.getCommentCount() > 0) {
            post.setCommentCount(post.getCommentCount() - 1);
            postRepository.save(post);
        }
        if (updatedComment.getAuthor() == null) {
            User author = userRepository.findById(updatedComment.getAuthorId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
            updatedComment.setAuthor(author);
        }
        return CommentResponse.fromEntity(updatedComment);
    }

    /**
     * Retrieves comments for a post.
     *
     * @param postId the post ID
     * @return CommentListResponse with parent comments and replies
     */
    @Override
    @Transactional(readOnly = true)
    public CommentListResponse getCommentsByPostId(Long postId, Long userId) {
        // Verify post exists
        postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Get parent comments with replies
        List<UserComment> parentComments =
            userCommentRepository.findParentCommentsByPostIdAndStatus(postId, CommentStatus.PUBLISHED, CommentStatus.PUBLISHED);

        // Convert to response DTOs
        List<CommentResponse> parentCommentResponses = parentComments.stream()
            .map(CommentResponse::fromEntity)
            .collect(Collectors.toList());

        // Resolve current user's like/dislike for each comment (and replies)
        if (userId != null && !parentCommentResponses.isEmpty()) {
            List<Long> commentIds = collectCommentIds(parentCommentResponses);
            if (!commentIds.isEmpty()) {
                List<UserCommentInteraction> interactions =
                    userCommentInteractionRepository.findById_UserIdAndId_CommentIdIn(userId, commentIds);
                java.util.Map<Long, InteractionType> typeByCommentId =
                    interactions.stream().collect(Collectors.toMap(i -> i.getId().getCommentId(), UserCommentInteraction::getType));
                applyUserInteractionToComments(parentCommentResponses, typeByCommentId);
            }
        }

        return CommentListResponse.fromParentComments(parentCommentResponses);
    }

    private static List<Long> collectCommentIds(List<CommentResponse> comments) {
        List<Long> ids = new java.util.ArrayList<>();
        for (CommentResponse c : comments) {
            ids.add(c.getId());
            if (c.getReplies() != null && !c.getReplies().isEmpty()) {
                ids.addAll(collectCommentIds(c.getReplies()));
            }
        }
        return ids;
    }

    private static void applyUserInteractionToComments(List<CommentResponse> comments, java.util.Map<Long, InteractionType> typeByCommentId) {
        for (CommentResponse c : comments) {
            c.setUserInteraction(typeByCommentId.get(c.getId()));
            if (c.getReplies() != null && !c.getReplies().isEmpty()) {
                applyUserInteractionToComments(c.getReplies(), typeByCommentId);
            }
        }
    }

    /**
     * Retrieves a specific comment with replies.
     *
     * @param commentId the comment ID
     * @return CommentResponse with comment details and replies
     */
    @Override
    @Transactional(readOnly = true)
    public CommentResponse getCommentById(Long commentId, Long userId) {
        UserComment comment = userCommentRepository.findByIdWithDetails(commentId, CommentStatus.PUBLISHED)
            .filter(c -> c.getStatus() == CommentStatus.PUBLISHED)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

        CommentResponse response = CommentResponse.fromEntity(comment);
        if (userId != null) {
            userCommentInteractionRepository.findByCommentIdAndUserId(commentId, userId)
                .ifPresent(interaction -> response.setUserInteraction(interaction.getType()));
            // Apply to replies if any
            if (response.getReplies() != null && !response.getReplies().isEmpty()) {
                List<Long> replyIds = collectCommentIds(response.getReplies());
                if (!replyIds.isEmpty()) {
                    List<UserCommentInteraction> interactions =
                        userCommentInteractionRepository.findById_UserIdAndId_CommentIdIn(userId, replyIds);
                    java.util.Map<Long, InteractionType> typeByCommentId =
                        interactions.stream().collect(Collectors.toMap(i -> i.getId().getCommentId(), UserCommentInteraction::getType));
                    applyUserInteractionToComments(response.getReplies(), typeByCommentId);
                }
            }
        }
        return response;
    }

    /**
     * Likes or dislikes a post.
     *
     * @param postId  the post ID
     * @param request the interaction request
     * @param userId  the ID of the user
     * @return InteractionResponse with updated counts
     */
    @Override
    @Transactional
    public InteractionResponse interactWithPost(Long postId, InteractionRequest request, Long userId) {
        // Verify post exists
        Post post = postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Verify user exists
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));

        // Check if user already interacted with this post
        Optional<UserPostInteraction> existingInteraction =
            userPostInteractionRepository.findByPostIdAndUserId(postId, userId);

        if (existingInteraction.isPresent()) {
            UserPostInteraction interaction = existingInteraction.get();

            // If same interaction type, remove it
            if (interaction.getType() == request.getType()) {
                return removePostInteraction(postId, userId);
            } else {
                // If different interaction type, update it
                interaction.setType(request.getType());
                userPostInteractionRepository.save(interaction);
            }
        } else {
            // Create new interaction
            UserPostInteractionKey key = new UserPostInteractionKey(postId, userId);
            UserPostInteraction interaction = UserPostInteraction.builder()
                .id(key)
                .type(request.getType())
                .post(post)
                .user(user)
                .build();
            userPostInteractionRepository.save(interaction);
        }

        // Update post counts
        updatePostCounts(postId);

        // Notify post author when someone likes/dislikes (do not notify self)
        if (!post.getAuthorId().equals(userId)) {
            String actorName = user.getFullname() != null ? user.getFullname() : "Một người dùng";
            String action = request.getType() == InteractionType.LIKE ? "thích" : "không thích";
String postUrl = "/forum/" + post.getId();
        sendForumNotification(
                post.getAuthorId(),
                request.getType() == InteractionType.LIKE ? "Ai đó đã thích bài viết" : "Ai đó đã không thích bài viết",
                actorName + " đã " + action + " bài viết của bạn.",
                postUrl
            );
        }

        // Get updated post
        Post updatedPost = postRepository.findById(postId).orElse(post);
        return InteractionResponse.fromPost(updatedPost, userId, request.getType());
    }

    /**
     * Likes or dislikes a comment.
     *
     * @param commentId the comment ID
     * @param request   the interaction request
     * @param userId    the ID of the user
     * @return InteractionResponse with updated counts
     */
    @Override
    @Transactional
    public InteractionResponse interactWithComment(Long commentId, InteractionRequest request, Long userId) {
        // Verify comment exists
        UserComment comment = userCommentRepository.findById(commentId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

        // Verify user exists
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));

        // Check if user already interacted with this comment
        Optional<UserCommentInteraction> existingInteraction =
            userCommentInteractionRepository.findByCommentIdAndUserId(commentId, userId);

        if (existingInteraction.isPresent()) {
            UserCommentInteraction interaction = existingInteraction.get();

            // If same interaction type, remove it
            if (interaction.getType() == request.getType()) {
                return removeCommentInteraction(commentId, userId);
            } else {
                // If different interaction type, update it
                interaction.setType(request.getType());
                userCommentInteractionRepository.save(interaction);
            }
        } else {
            // Create new interaction
            UserCommentInteractionKey key = new UserCommentInteractionKey(commentId, userId);
            UserCommentInteraction interaction = UserCommentInteraction.builder()
                .id(key)
                .type(request.getType())
                .comment(comment)
                .user(user)
                .build();
            userCommentInteractionRepository.save(interaction);
        }

        // Update comment counts
        updateCommentCounts(commentId);

        // Notify comment author when someone likes/dislikes (do not notify self)
        if (!comment.getAuthorId().equals(userId)) {
            String actorName = user.getFullname() != null ? user.getFullname() : "Một người dùng";
            String action = request.getType() == InteractionType.LIKE ? "thích" : "không thích";
            Post commentPost = postRepository.findById(comment.getPostId()).orElse(null);
            String postUrl = commentPost != null ? "/forum/" + commentPost.getId() : null;
            sendForumNotification(
                comment.getAuthorId(),
                request.getType() == InteractionType.LIKE ? "Ai đó đã thích bình luận" : "Ai đó đã không thích bình luận",
                actorName + " đã " + action + " bình luận của bạn.",
                postUrl
            );
        }

        // Get updated comment
        UserComment updatedComment = userCommentRepository.findById(commentId).orElse(comment);
        return InteractionResponse.fromComment(updatedComment, userId, request.getType());
    }

    /**
     * Removes interaction from a post.
     *
     * @param postId the post ID
     * @param userId the ID of the user
     * @return InteractionResponse with updated counts
     */
    @Override
    @Transactional
    public InteractionResponse removePostInteraction(Long postId, Long userId) {
        // Verify post exists
        Post post = postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Remove interaction
        userPostInteractionRepository.deleteByPostIdAndUserId(postId, userId);

        // Update post counts
        updatePostCounts(postId);

        // Get updated post
        Post updatedPost = postRepository.findById(postId).orElse(post);
        return InteractionResponse.fromPost(updatedPost, userId, null);
    }

    /**
     * Removes interaction from a comment.
     *
     * @param commentId the comment ID
     * @param userId    the ID of the user
     * @return InteractionResponse with updated counts
     */
    @Override
    @Transactional
    public InteractionResponse removeCommentInteraction(Long commentId, Long userId) {
        // Verify comment exists
        UserComment comment = userCommentRepository.findById(commentId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

        // Remove interaction
        userCommentInteractionRepository.deleteByCommentIdAndUserId(commentId, userId);

        // Update comment counts
        updateCommentCounts(commentId);

        // Get updated comment
        UserComment updatedComment = userCommentRepository.findById(commentId).orElse(comment);
        return InteractionResponse.fromComment(updatedComment, userId, null);
    }

    /**
     * Updates post like/dislike counts.
     *
     * @param postId the post ID
     */
    private void updatePostCounts(Long postId) {
        long likeCount = userPostInteractionRepository.countByPostIdAndType(postId, InteractionType.LIKE);
        long dislikeCount = userPostInteractionRepository.countByPostIdAndType(postId, InteractionType.DISLIKE);

        postRepository.updatePostCounts(postId, (int) likeCount, (int) dislikeCount);
    }

    /**
     * Updates comment like/dislike counts.
     *
     * @param commentId the comment ID
     */
    private void updateCommentCounts(Long commentId) {
        long likeCount = userCommentInteractionRepository.countByCommentIdAndType(commentId, InteractionType.LIKE);
        long dislikeCount =
            userCommentInteractionRepository.countByCommentIdAndType(commentId, InteractionType.DISLIKE);

        userCommentRepository.updateCommentCounts(commentId, (int) likeCount, (int) dislikeCount);
    }

    /**
     * Sets comment_count on each PostResponse to the number of PUBLISHED comments only.
     */
    private void setPublishedCommentCounts(List<PostResponse> posts, List<Long> postIds) {
        if (postIds == null || postIds.isEmpty()) {
            return;
        }
        List<Object[]> rows = userCommentRepository.countByPostIdInAndStatusGroupByPostId(postIds, CommentStatus.PUBLISHED);
        Map<Long, Integer> countByPostId = new HashMap<>();
        for (Object[] row : rows) {
            Long postId = (Long) row[0];
            Integer count = ((Number) row[1]).intValue();
            countByPostId.put(postId, count);
        }
        for (PostResponse pr : posts) {
            pr.setCommentCount(countByPostId.getOrDefault(pr.getId(), 0));
        }
    }

    /**
     * Retrieves all topics with type POST.
     *
     * @return TopicListResponse with all POST topics
     */
    @Override
    @Transactional(readOnly = true)
    public TopicListResponse getPostTopics() {
        List<Topic> topics = topicRepository.findByType(TopicType.POST);
        List<TopicResponse> topicResponses = topics.stream()
            .map(TopicResponse::fromEntity)
            .collect(Collectors.toList());
        return TopicListResponse.fromTopics(topicResponses);
    }

    /**
     * Filters posts by various criteria.
     *
     * @param request the filter request with criteria
     * @return PostFilterResponse with filtered posts
     */
    @Override
    @Transactional(readOnly = true)
    public PostFilterResponse filterPosts(PostFilterRequest request, Long userId) {
        // Convert 1-based page to 0-based for Spring Data JPA
        int zeroBasedPage = Math.max(0, request.getPage() - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, request.getSize());

        // Determine which repository method to use based on provided filters
        Page<Post> postPage = getFilteredPosts(request, pageable);
        List<Post> content = postPage.getContent();

        PostFilterResponse response = PostFilterResponse.fromPosts(
            content,
            (int) postPage.getTotalElements(),
            postPage.getTotalPages(),
            postPage.getNumber() + 1, // Convert back to 1-based for response
            postPage.getSize()
        );
        setPublishedCommentCounts(response.getPosts(), content.stream().map(Post::getId).collect(Collectors.toList()));

        // Resolve current user's like/dislike for each post
        if (userId != null && !content.isEmpty()) {
            List<Long> postIds = content.stream().map(Post::getId).collect(Collectors.toList());
            List<UserPostInteraction> interactions =
                userPostInteractionRepository.findById_UserIdAndId_PostIdIn(userId, postIds);
            java.util.Map<Long, InteractionType> typeByPostId =
                interactions.stream().collect(Collectors.toMap(i -> i.getId().getPostId(), UserPostInteraction::getType));
            for (PostResponse pr : response.getPosts()) {
                pr.setUserInteraction(typeByPostId.get(pr.getId()));
            }
        }

        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public PostFilterResponse getAdminPosts(int page, int size) {
        int zeroBasedPage = Math.max(0, page - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, size <= 0 ? 10 : Math.min(size, 100));
        Page<Post> postPage = postRepository.findAllByOrderByCreatedAtDesc(pageable);
        List<Post> content = postPage.getContent();
        PostFilterResponse response = PostFilterResponse.fromPosts(
            content,
            (int) postPage.getTotalElements(),
            postPage.getTotalPages(),
            postPage.getNumber() + 1,
            postPage.getSize()
        );
        setPublishedCommentCounts(response.getPosts(), content.stream().map(Post::getId).collect(Collectors.toList()));
        return response;
    }

    @Override
    @Transactional(readOnly = true)
    public PostFilterResponse getMyPosts(Long authorId, int page, int size) {
        int zeroBasedPage = Math.max(0, page - 1);
        Pageable pageable = PageRequest.of(zeroBasedPage, size <= 0 ? 10 : Math.min(size, 100));
        Page<Post> postPage = postRepository.findByAuthorIdOrderByCreatedAtDesc(authorId, pageable);
        List<Post> content = postPage.getContent();
        PostFilterResponse response = PostFilterResponse.fromPosts(
            content,
            (int) postPage.getTotalElements(),
            postPage.getTotalPages(),
            postPage.getNumber() + 1,
            postPage.getSize()
        );
        setPublishedCommentCounts(response.getPosts(), content.stream().map(Post::getId).collect(Collectors.toList()));
        // Resolve current user's like/dislike for each post
        if (authorId != null && !content.isEmpty()) {
            List<Long> postIds = content.stream().map(Post::getId).collect(Collectors.toList());
            List<UserPostInteraction> interactions =
                userPostInteractionRepository.findById_UserIdAndId_PostIdIn(authorId, postIds);
            java.util.Map<Long, InteractionType> typeByPostId =
                interactions.stream().collect(Collectors.toMap(i -> i.getId().getPostId(), UserPostInteraction::getType));
            for (PostResponse pr : response.getPosts()) {
                pr.setUserInteraction(typeByPostId.get(pr.getId()));
            }
        }
        return response;
    }

    /**
     * Determines the appropriate repository method based on filter criteria.
     *
     * @param request  the filter request
     * @param pageable pagination information
     * @return Page of filtered posts
     */
    private Page<Post> getFilteredPosts(PostFilterRequest request, Pageable pageable) {
        Long topicId = request.getTopicId();
        Long authorId = request.getAuthorId();

        // Convert Long timestamp to Date
        Date startTime = convertTimestampToDate(request.getStartTime(), true);  // true = use epoch if null
        Date endTime = convertTimestampToDate(request.getEndTime(), false);     // false = use now if null

        // Use a more flexible approach with custom query
        return postRepository.findPostsWithFilters(topicId, authorId, startTime, endTime, pageable);
    }

    /**
     * Converts Long timestamp to Date with fallback logic.
     *
     * @param timestamp      the timestamp in milliseconds (can be null)
     * @param useEpochIfNull if true, use epoch time (1970) when null; if false, use current time
     * @return Date object
     */
    private Date convertTimestampToDate(Long timestamp, boolean useEpochIfNull) {
        if (timestamp != null) {
            return new Date(timestamp);
        }

        if (useEpochIfNull) {
            // Use epoch time (January 1, 1970)
            return new Date(0L);
        } else {
            // Use current time
            return new Date();
        }
    }

    /**
     * Updates post status (Admin only).
     *
     * @param postId the post ID
     * @param status the new status
     * @return PostResponse with updated post information
     */
    @Override
    @Transactional
    public PostResponse updatePostStatus(Long postId, PostStatus status) {
        Post post = postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        PostStatus previousStatus = post.getStatus();
        post.setStatus(status);
        Post updatedPost = postRepository.save(post);

        // Notify author when post is approved (AI or admin) for the first time
        if (status == PostStatus.PUBLISHED && previousStatus != PostStatus.PUBLISHED) {
            sendForumNotification(
                updatedPost.getAuthorId(),
                "Bài đăng đã được duyệt",
                "Bài đăng \"" + updatedPost.getTitle() + "\" của bạn đã được phê duyệt.",
                "/forum/" + updatedPost.getId()
            );
        }

        // Load author for response
        if (updatedPost.getAuthor() == null) {
            User author = userRepository.findById(updatedPost.getAuthorId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
            updatedPost.setAuthor(author);
        }

        PostResponse postResponse = PostResponse.fromEntity(updatedPost);
        postResponse.setCommentCount((int) userCommentRepository.countByPostIdAndStatus(updatedPost.getId(), CommentStatus.PUBLISHED));
        return postResponse;
    }

    @Override
    @Transactional
    public PostResponse deleteMyPost(Long postId, Long userId) {
        Post post = postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        if (!post.getAuthorId().equals(userId)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, POST_DELETE_FORBIDDEN);
        }
        if (post.getStatus() != PostStatus.PUBLISHED && post.getStatus() != PostStatus.DRAFT) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, POST_DELETE_FORBIDDEN);
        }

        post.setStatus(PostStatus.DELETED);
        Post updatedPost = postRepository.save(post);

        if (updatedPost.getAuthor() == null) {
            User author = userRepository.findById(updatedPost.getAuthorId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
            updatedPost.setAuthor(author);
        }
        PostResponse postResponse = PostResponse.fromEntity(updatedPost);
        postResponse.setCommentCount((int) userCommentRepository.countByPostIdAndStatus(updatedPost.getId(), CommentStatus.PUBLISHED));
        return postResponse;
    }

    /**
     * Updates comment status (Admin only).
     *
     * @param commentId the comment ID
     * @param status the new status
     * @return CommentResponse with updated comment information
     */
    @Override
    @Transactional
    public CommentResponse updateCommentStatus(Long commentId, CommentStatus status) {
        UserComment comment = userCommentRepository.findById(commentId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

        comment.setStatus(status);
        UserComment updatedComment = userCommentRepository.save(comment);

        // Load author for response
        if (updatedComment.getAuthor() == null) {
            User author = userRepository.findById(updatedComment.getAuthorId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
            updatedComment.setAuthor(author);
        }

        return CommentResponse.fromEntity(updatedComment);
    }

    /**
     * Requests AI moderation for a post.
     * - AI approved (pass >=80% + no mandatory violation) → PUBLISHED
     * - Mandatory violation → REJECTED
     * - Not enough criteria but no mandatory violation → stays DRAFT (admin reviews)
     * - AI service error → stays DRAFT (admin reviews as fallback)
     *
     * @param postId the post ID
     * @param userId the current user ID (must be the author)
     * @return Map with moderation result details
     */
    @Override
    @Transactional
    public Map<String, Object> requestAiModeration(Long postId, Long userId) {
        Post post = postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Only the author can request AI moderation
        if (!post.getAuthorId().equals(userId)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, POST_DELETE_FORBIDDEN);
        }

        // Only DRAFT posts can be submitted for AI moderation
        if (post.getStatus() != PostStatus.DRAFT) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                "Only DRAFT posts can be submitted for AI moderation");
        }

        Map<String, Object> result = new HashMap<>();
        result.put("post_id", postId);

        try {
            // Build AI moderation request
            ContentModerationRequest aiRequest = ContentModerationRequest.builder()
                .postId(postId)
                .title(post.getTitle())
                .content(post.getContent())
                .temperature(0.1)
                .build();

            // Call AI service with fallback
            ContentModerationResponse aiResponse = aiServiceClient.callWithFallback(
                "content_moderation", provider -> {
                    aiRequest.setProvider(provider);
                    return aiServiceClient.moderateContent(aiRequest);
                });

            if (Boolean.TRUE.equals(aiResponse.getMandatoryViolation())) {
                // Mandatory violation → auto reject
                post.setStatus(PostStatus.REJECTED);
                postRepository.save(post);

                result.put("status", "REJECTED");
                result.put("message", "ai.moderation.auto.rejected");
            } else if (Boolean.TRUE.equals(aiResponse.getApproved())) {
                // Passed >=80% criteria + no mandatory violation → auto approve
                post.setStatus(PostStatus.PUBLISHED);
                postRepository.save(post);

                sendForumNotification(
                    post.getAuthorId(),
                    "Bài đăng đã được duyệt",
                    "Bài đăng \"" + post.getTitle() + "\" của bạn đã được phê duyệt.",
                    "/forum/" + post.getId()
                );

                result.put("status", "PUBLISHED");
                result.put("message", "ai.moderation.auto.approved");
            } else {
                // Not enough criteria passed, no mandatory violation → admin reviews
                // Keep status as DRAFT
                result.put("status", "DRAFT");
                result.put("message", "ai.moderation.needs.review");
            }

            result.put("approved", aiResponse.getApproved());
            result.put("mandatory_violation", aiResponse.getMandatoryViolation());
            result.put("pass_rate", aiResponse.getPassRate());
            result.put("passed_criteria", aiResponse.getPassedCriteria());
            result.put("total_criteria", aiResponse.getTotalCriteria());
            result.put("criteria_results", aiResponse.getCriteriaResults());
            result.put("summary", aiResponse.getSummary());
            result.put("tokens_used", aiResponse.getTokensUsed());
            result.put("provider", aiResponse.getProvider());
            result.put("model", aiResponse.getModel());

        } catch (Exception e) {
            // AI service failed → keep as DRAFT for admin manual review
            result.put("status", "DRAFT");
            result.put("message", "ai.moderation.failed");
            result.put("error", "AI moderation service unavailable, post will be reviewed by admin");
        }

        // Load author for response
        if (post.getAuthor() == null) {
            User author = userRepository.findById(post.getAuthorId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
            post.setAuthor(author);
        }

        PostResponse postResponse = PostResponse.fromEntity(post);
        postResponse.setCommentCount((int) userCommentRepository.countByPostIdAndStatus(post.getId(), CommentStatus.PUBLISHED));
        result.put("post", postResponse);

        return result;
    }
}
