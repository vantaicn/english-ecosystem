package com.us.aivstep.service;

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
import com.us.aivstep.enums.forum.CommentStatus;
import com.us.aivstep.enums.forum.InteractionType;
import com.us.aivstep.enums.forum.PostStatus;
import com.us.aivstep.enums.forum.TopicType;
import java.util.Map;
import java.util.Map;

/**
 * Service interface for forum operations.
 */
public interface ForumService {
    
    /**
     * Creates a new post and automatically submits it for AI moderation.
     *
     * @param request the create post request
     * @param authorId the ID of the author
     * @return Map containing post info and AI moderation result
     */
    Map<String, Object> createPost(CreatePostRequest request, Long authorId);

    /**
     * Updates a post. Only the author can update (title, content, topic_id, optional slug).
     *
     * @param postId the post ID
     * @param request the update request
     * @param userId the current user ID (must be the author)
     * @return PostResponse with updated post
     */
    PostResponse updatePost(Long postId, UpdatePostRequest request, Long userId);
    
    /**
     * Retrieves post details by ID.
     *
     * @param postId the post ID
     * @param userId the current user ID (optional, null if not authenticated) for user_liked/user_disliked
     * @return PostDetailResponse with post details and comments
     */
    PostDetailResponse getPostDetail(Long postId, Long userId);
    
    /**
     * Retrieves post by slug.
     *
     * @param slug the post slug
     * @param userId the current user ID (optional, null if not authenticated) for user_liked/user_disliked
     * @return PostDetailResponse with post details and comments
     */
    PostDetailResponse getPostBySlug(String slug, Long userId);
    
    /**
     * Creates a new comment.
     *
     * @param request the create comment request
     * @param authorId the ID of the author
     * @return CommentResponse with created comment information
     */
    CommentResponse createComment(CreateCommentRequest request, Long authorId);
    
    /**
     * Updates a comment.
     *
     * @param commentId the comment ID
     * @param request the update comment request
     * @param authorId the ID of the author
     * @return CommentResponse with updated comment information
     */
    CommentResponse updateComment(Long commentId, UpdateCommentRequest request, Long authorId);

    /**
     * User soft-deletes own comment (sets status to DELETED). Only the author can do this.
     *
     * @param commentId the comment ID
     * @param userId the current user ID (must be the author)
     * @return CommentResponse with updated comment
     */
    CommentResponse deleteMyComment(Long commentId, Long userId);
    
    /**
     * Retrieves comments for a post.
     *
     * @param postId the post ID
     * @param userId the current user ID (optional, null if not authenticated) for user_liked/user_disliked
     * @return CommentListResponse with parent comments and replies
     */
    CommentListResponse getCommentsByPostId(Long postId, Long userId);
    
    /**
     * Retrieves a specific comment with replies.
     *
     * @param commentId the comment ID
     * @param userId the current user ID (optional, null if not authenticated) for user_liked/user_disliked
     * @return CommentResponse with comment details and replies
     */
    CommentResponse getCommentById(Long commentId, Long userId);
    
    /**
     * Likes or dislikes a post.
     *
     * @param postId the post ID
     * @param request the interaction request
     * @param userId the ID of the user
     * @return InteractionResponse with updated counts
     */
    InteractionResponse interactWithPost(Long postId, InteractionRequest request, Long userId);
    
    /**
     * Likes or dislikes a comment.
     *
     * @param commentId the comment ID
     * @param request the interaction request
     * @param userId the ID of the user
     * @return InteractionResponse with updated counts
     */
    InteractionResponse interactWithComment(Long commentId, InteractionRequest request, Long userId);
    
    /**
     * Removes interaction from a post.
     *
     * @param postId the post ID
     * @param userId the ID of the user
     * @return InteractionResponse with updated counts
     */
    InteractionResponse removePostInteraction(Long postId, Long userId);
    
    /**
     * Removes interaction from a comment.
     *
     * @param commentId the comment ID
     * @param userId the ID of the user
     * @return InteractionResponse with updated counts
     */
    InteractionResponse removeCommentInteraction(Long commentId, Long userId);
    
    /**
     * Retrieves all topics with type POST.
     *
     * @return TopicListResponse with all POST topics
     */
    TopicListResponse getPostTopics();
    
    /**
     * Filters posts by various criteria.
     *
     * @param request the filter request with criteria
     * @param userId the current user ID (optional, null if not authenticated) for user_liked/user_disliked per post
     * @return PostFilterResponse with filtered posts
     */
    PostFilterResponse filterPosts(PostFilterRequest request, Long userId);

    /**
     * Admin: get all posts (all statuses) with pagination.
     *
     * @param page page number (1-based)
     * @param size page size
     * @return PostFilterResponse with paginated posts
     */
    PostFilterResponse getAdminPosts(int page, int size);

    /**
     * Get all posts of the current user (all statuses) with pagination.
     *
     * @param authorId the current user ID
     * @param page page number (1-based)
     * @param size page size
     * @return PostFilterResponse with paginated posts
     */
    PostFilterResponse getMyPosts(Long authorId, int page, int size);
    
    /**
     * Updates post status (Admin only).
     *
     * @param postId the post ID
     * @param status the new status
     * @return PostResponse with updated post information
     */
    PostResponse updatePostStatus(Long postId, PostStatus status);

    /**
     * User soft-deletes own post (PUBLISHED or DRAFT -> DELETED). Only the author can do this.
     *
     * @param postId the post ID
     * @param userId the current user ID (must be the author)
     * @return PostResponse with updated post
     */
    PostResponse deleteMyPost(Long postId, Long userId);
    
    /**
     * Updates comment status (Admin only).
     *
     * @param commentId the comment ID
     * @param status the new status
     * @return CommentResponse with updated comment information
     */
    CommentResponse updateCommentStatus(Long commentId, CommentStatus status);

    /**
     * Requests AI moderation for a post. 
     * If approved by AI → status changes to PUBLISHED.
     * If mandatory violation → status changes to REJECTED.
     * If not enough criteria passed → stays DRAFT for admin manual review.
     *
     * @param postId the post ID
     * @param userId the current user ID (must be the author)
     * @return Map with moderation result details
     */
    Map<String, Object> requestAiModeration(Long postId, Long userId);
}