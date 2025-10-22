package com.us.aivstep.service;

import com.us.aivstep.dto.forum.CreatePostRequest;
import com.us.aivstep.dto.forum.PostDetailResponse;
import com.us.aivstep.dto.forum.PostResponse;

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
}