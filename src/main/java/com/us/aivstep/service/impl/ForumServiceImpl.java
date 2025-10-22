package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.POST_NOT_FOUND;

import com.us.aivstep.dto.forum.CreatePostRequest;
import com.us.aivstep.dto.forum.PostDetailResponse;
import com.us.aivstep.dto.forum.PostResponse;
import com.us.aivstep.entity.Post;
import com.us.aivstep.enums.forum.PostStatus;
import com.us.aivstep.repository.PostRepository;
import com.us.aivstep.service.ForumService;
import org.springframework.beans.factory.annotation.Autowired;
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

    @Autowired
    public ForumServiceImpl(PostRepository postRepository) {
        this.postRepository = postRepository;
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
        Post fullPost = postRepository.findByIdWithAuthor(savedPost.getId())
            .orElse(savedPost);
        return PostResponse.fromEntity(fullPost);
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
}
