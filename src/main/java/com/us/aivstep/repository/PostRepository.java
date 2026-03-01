package com.us.aivstep.repository;

import com.us.aivstep.entity.Post;
import com.us.aivstep.enums.forum.PostStatus;
import jakarta.persistence.TemporalType;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.Temporal;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

/**
 * Repository interface for forum operations.
 */
@Repository
public interface PostRepository extends JpaRepository<Post, Long> {
    /**
     * Finds post by slug.
     *
     * @param slug the post slug
     * @return optional post with the slug
     */
    Optional<Post> findBySlug(String slug);

    /**
     * Checks if slug exists.
     *
     * @param slug the slug to check
     * @return true if slug exists, false otherwise
     */
    boolean existsBySlug(String slug);

    /**
     * Checks if slug exists for a different post (for update uniqueness).
     */
    boolean existsBySlugAndIdNot(String slug, Long id);

    /**
     * Finds published posts with author and comments.
     *
     * @param postId the post ID
     * @return optional post with author and comments
     */
    @Query("SELECT p FROM Post p "
        + "LEFT JOIN FETCH p.author "
        + "LEFT JOIN FETCH p.comments c "
        + "LEFT JOIN FETCH c.author "
        + "WHERE p.id = :postId AND p.status = 'PUBLISHED'")
    Optional<Post> findPublishedPostWithDetails(@Param("postId") Long postId);

    /**
     * Finds post by ID with author and comments (any status).
     */
    @Query("SELECT p FROM Post p "
        + "LEFT JOIN FETCH p.author "
        + "LEFT JOIN FETCH p.comments c "
        + "LEFT JOIN FETCH c.author "
        + "WHERE p.id = :postId")
    Optional<Post> findPostWithDetails(@Param("postId") Long postId);

    /**
     * Increments view count for a post.
     *
     * @param postId the post ID
     */
    @Modifying
    @Query("UPDATE Post p SET p.viewCount = p.viewCount + 1 WHERE p.id = :postId")
    void incrementViewCount(@Param("postId") Long postId);

    /**
     * Updates post like/dislike counts.
     *
     * @param postId       the post ID
     * @param likeCount    the new like count
     * @param dislikeCount the new dislike count
     */
    @Modifying(clearAutomatically = true, flushAutomatically = true)
    @Transactional
    @Query("UPDATE Post p SET p.likeCount = :likeCount, p.dislikeCount = :dislikeCount WHERE p.id = :postId")
    void updatePostCounts(@Param("postId") Long postId, @Param("likeCount") Integer likeCount,
                          @Param("dislikeCount") Integer dislikeCount);

    /**
     * Finds posts with flexible filtering criteria using custom query.
     * This method replaces multiple if-else conditions with a single dynamic query.
     *
     * @param topicId   the topic ID (optional)
     * @param authorId  the author ID (optional)
     * @param startTime the start time (optional)
     * @param endTime   the end time (optional)
     * @param pageable  pagination information
     * @return page of posts matching the criteria
     */
    @Query("""
        SELECT p FROM Post p
        WHERE (:topicId IS NULL OR p.topicId = :topicId)
          AND (:authorId IS NULL OR p.authorId = :authorId)
          AND (p.createdAt >= :startTime)
          AND (p.createdAt <= :endTime)
          AND p.status = 'PUBLISHED'
        ORDER BY p.createdAt DESC
        """)
    Page<Post> findPostsWithFilters(
        @Param("topicId") Long topicId,
        @Param("authorId") Long authorId,
        @Param("startTime") Date startTime,
        @Param("endTime") Date endTime,
        Pageable pageable);

    /**
     * Counts posts by topic ID.
     */
    long countByTopicId(Long topicId);

    /**
     * Counts posts whose topic ID is in the given list.
     */
    long countByTopicIdIn(List<Long> topicIds);

    /**
     * Returns post IDs for the given topic IDs (for aggregate counts).
     */
    @Query("SELECT p.id FROM Post p WHERE p.topicId IN :topicIds")
    List<Long> findPostIdsByTopicIdIn(@Param("topicIds") List<Long> topicIds);

    /**
     * Finds all posts ordered by created_at desc (for admin list, all statuses).
     */
    Page<Post> findAllByOrderByCreatedAtDesc(Pageable pageable);

    /**
     * Finds posts by author ordered by created_at desc (for "my posts", all statuses).
     */
    Page<Post> findByAuthorIdOrderByCreatedAtDesc(Long authorId, Pageable pageable);
}
