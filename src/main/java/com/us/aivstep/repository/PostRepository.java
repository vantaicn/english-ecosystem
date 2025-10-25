package com.us.aivstep.repository;

import com.us.aivstep.entity.Post;
import com.us.aivstep.enums.forum.PostStatus;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

/**
 * Repository interface for forum operations.
 */
@Repository
public interface PostRepository extends JpaRepository<Post, Long> {

    /**
     * Finds posts by topic ID.
     *
     * @param topicId the topic ID
     * @return list of posts for the topic
     */
    List<Post> findByTopicId(Long topicId);

    /**
     * Finds posts by author ID.
     *
     * @param authorId the author ID
     * @return list of posts by the author
     */
    List<Post> findByAuthorId(Long authorId);

    /**
     * Finds posts by status.
     *
     * @param status the post status
     * @return list of posts with the status
     */
    List<Post> findByStatus(PostStatus status);

    /**
     * Finds posts by topic ID and status.
     *
     * @param topicId the topic ID
     * @param status  the post status
     * @return list of posts for the topic with the status
     */
    List<Post> findByTopicIdAndStatus(Long topicId, PostStatus status);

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
     * Finds published posts with author and comments.
     *
     * @param postId the post ID
     * @return optional post with author and comments
     */
    @Query("SELECT p FROM Post p " +
        "LEFT JOIN FETCH p.author " +
        "LEFT JOIN FETCH p.comments c " +
        "LEFT JOIN FETCH c.author " +
        "WHERE p.id = :postId AND p.status = 'PUBLISHED'")
    Optional<Post> findPublishedPostWithDetails(@Param("postId") Long postId);

    /**
     * Increments view count for a post.
     *
     * @param postId the post ID
     */
    @Modifying
    @Query("UPDATE Post p SET p.viewCount = p.viewCount + 1 WHERE p.id = :postId")
    void incrementViewCount(@Param("postId") Long postId);

    @Query("SELECT p FROM Post p JOIN FETCH p.author WHERE p.id = :id")
    Optional<Post> findByIdWithAuthor(@Param("id") Long id);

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
}
