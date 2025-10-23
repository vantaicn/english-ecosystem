package com.us.aivstep.service;

import com.us.aivstep.dto.forum.CommentListResponse;
import com.us.aivstep.dto.forum.CommentResponse;
import com.us.aivstep.dto.forum.CreateCommentRequest;
import com.us.aivstep.dto.forum.CreatePostRequest;
import com.us.aivstep.dto.forum.PostDetailResponse;
import com.us.aivstep.dto.forum.PostResponse;
import com.us.aivstep.dto.forum.UpdateCommentRequest;

/**
 * Service interface for forum operations.
 */
public interface ForumService {
    
    /**
     * Creates a new post.
     *
     * @param request the create post request
     * @param authorId the ID of the author
     * @return PostResponse with created post information
     */
    PostResponse createPost(CreatePostRequest request, Long authorId);
    
    /**
     * Retrieves post details by ID.
     *
     * @param postId the post ID
     * @return PostDetailResponse with post details and comments
     */
    PostDetailResponse getPostDetail(Long postId);
    
    /**
     * Retrieves post by slug.
     *
     * @param slug the post slug
     * @return PostDetailResponse with post details and comments
     */
    PostDetailResponse getPostBySlug(String slug);
    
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
     * Retrieves comments for a post.
     *
     * @param postId the post ID
     * @return CommentListResponse with parent comments and replies
     */
    CommentListResponse getCommentsByPostId(Long postId);
    
    /**
     * Retrieves a specific comment with replies.
     *
     * @param commentId the comment ID
     * @return CommentResponse with comment details and replies
     */
    CommentResponse getCommentById(Long commentId);
}