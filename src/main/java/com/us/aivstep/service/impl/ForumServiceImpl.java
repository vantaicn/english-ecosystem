package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.COMMENT_NOT_FOUND;
import static com.us.aivstep.constant.Message.POST_NOT_FOUND;
import static com.us.aivstep.constant.Message.USER_NOT_FOUND;

import com.us.aivstep.dto.forum.CommentListResponse;
import com.us.aivstep.dto.forum.CommentResponse;
import com.us.aivstep.dto.forum.CreateCommentRequest;
import com.us.aivstep.dto.forum.CreatePostRequest;
import com.us.aivstep.dto.forum.InteractionRequest;
import com.us.aivstep.dto.forum.InteractionResponse;
import com.us.aivstep.dto.forum.PostDetailResponse;
import com.us.aivstep.dto.forum.PostResponse;
import com.us.aivstep.dto.forum.UpdateCommentRequest;
import com.us.aivstep.entity.Post;
import com.us.aivstep.entity.User;
import com.us.aivstep.entity.UserComment;
import com.us.aivstep.entity.UserCommentInteraction;
import com.us.aivstep.entity.UserCommentInteractionKey;
import com.us.aivstep.entity.UserPostInteraction;
import com.us.aivstep.entity.UserPostInteractionKey;
import com.us.aivstep.enums.forum.CommentStatus;
import com.us.aivstep.enums.forum.InteractionType;
import com.us.aivstep.enums.forum.PostStatus;
import com.us.aivstep.repository.PostRepository;
import com.us.aivstep.repository.UserCommentInteractionRepository;
import com.us.aivstep.repository.UserCommentRepository;
import com.us.aivstep.repository.UserPostInteractionRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.ForumService;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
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

    @Autowired
    public ForumServiceImpl(
        PostRepository postRepository,
        UserRepository userRepository,
        UserCommentRepository userCommentRepository,
        UserPostInteractionRepository userPostInteractionRepository,
        UserCommentInteractionRepository userCommentInteractionRepository) {
        this.postRepository = postRepository;
        this.userRepository = userRepository;
        this.userCommentRepository = userCommentRepository;
        this.userPostInteractionRepository = userPostInteractionRepository;
        this.userCommentInteractionRepository = userCommentInteractionRepository;
    }

    /**
     * Creates a new post.
     *
     * @param request  the create post request
     * @param authorId the ID of the author
     * @return PostResponse with created post information
     */
    @Override
    @Transactional
    public PostResponse createPost(CreatePostRequest request, Long authorId) {
        // Generate slug if not provided
        String slug = request.getSlug();
        if (slug == null || slug.trim().isEmpty()) {
            slug = generateSlug(request.getContent());
        }

        // Ensure slug is unique
        slug = ensureUniqueSlug(slug);

        // Create new post
        Post post = Post.builder()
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

        return PostResponse.fromEntity(savedPost);
    }

    /**
     * Retrieves post details by ID.
     *
     * @param postId the post ID
     * @return PostDetailResponse with post details and comments
     */
    @Override
    @Transactional
    public PostDetailResponse getPostDetail(Long postId) {
        Post post = postRepository.findPublishedPostWithDetails(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Increment view count
        postRepository.incrementViewCount(postId);

        return PostDetailResponse.fromEntity(post);
    }

    /**
     * Retrieves post by slug.
     *
     * @param slug the post slug
     * @return PostDetailResponse with post details and comments
     */
    @Override
    @Transactional
    public PostDetailResponse getPostBySlug(String slug) {
        Post post = postRepository.findBySlug(slug)
            .filter(p -> p.getStatus() == PostStatus.PUBLISHED)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Increment view count
        postRepository.incrementViewCount(post.getId());

        return PostDetailResponse.fromEntity(post);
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

    /**
     * Retrieves comments for a post.
     *
     * @param postId the post ID
     * @return CommentListResponse with parent comments and replies
     */
    @Override
    @Transactional(readOnly = true)
    public CommentListResponse getCommentsByPostId(Long postId) {
        // Verify post exists
        postRepository.findById(postId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, POST_NOT_FOUND));

        // Get parent comments with replies
        List<UserComment> parentComments =
            userCommentRepository.findParentCommentsByPostIdAndStatus(postId, CommentStatus.PUBLISHED);

        // Convert to response DTOs
        List<CommentResponse> parentCommentResponses = parentComments.stream()
            .map(CommentResponse::fromEntity)
            .collect(Collectors.toList());

        return CommentListResponse.fromParentComments(parentCommentResponses);
    }

    /**
     * Retrieves a specific comment with replies.
     *
     * @param commentId the comment ID
     * @return CommentResponse with comment details and replies
     */
    @Override
    @Transactional(readOnly = true)
    public CommentResponse getCommentById(Long commentId) {
        UserComment comment = userCommentRepository.findByIdWithDetails(commentId)
            .filter(c -> c.getStatus() == CommentStatus.PUBLISHED)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, COMMENT_NOT_FOUND));

        return CommentResponse.fromEntity(comment);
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
}
