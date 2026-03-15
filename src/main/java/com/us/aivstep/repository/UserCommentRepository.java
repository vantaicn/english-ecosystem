package com.us.aivstep.repository;

import com.us.aivstep.entity.UserComment;
import com.us.aivstep.enums.forum.CommentStatus;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

/**
 * Repository interface for user comment operations.
 */
@Repository
public interface UserCommentRepository extends JpaRepository<UserComment, Long> {

    /**
     * Finds parent comments (comments without parent) for a post.
     * Only replies with status = replyStatus are fetched (e.g. PUBLISHED only, so DELETED replies are hidden).
     *
     * @param postId      the post ID
     * @param status      the comment status for parent comments
     * @param replyStatus the status for replies to include (e.g. PUBLISHED)
     * @return list of parent comments with filtered replies
     */
    @Query("SELECT DISTINCT c FROM UserComment c "
        + "LEFT JOIN FETCH c.author "
        + "LEFT JOIN FETCH c.replies r "
        + "LEFT JOIN FETCH r.author "
        + "WHERE c.postId = :postId AND c.parentCommentId IS NULL AND c.status = :status "
        + "AND (r.id IS NULL OR r.status = :replyStatus) "
        + "ORDER BY c.createdAt ASC")
    List<UserComment> findParentCommentsByPostIdAndStatus(@Param("postId") Long postId,
                                                          @Param("status") CommentStatus status,
                                                          @Param("replyStatus") CommentStatus replyStatus);

    /**
     * Finds comment by ID with author and replies. Only replies with replyStatus are included (e.g. PUBLISHED).
     *
     * @param commentId   the comment ID
     * @param replyStatus the status for replies to include (e.g. PUBLISHED)
     * @return optional comment with author and filtered replies
     */
    @Query("SELECT DISTINCT c FROM UserComment c "
        + "LEFT JOIN FETCH c.author "
        + "LEFT JOIN FETCH c.replies r "
        + "LEFT JOIN FETCH r.author "
        + "WHERE c.id = :commentId AND (r.id IS NULL OR r.status = :replyStatus)")
    Optional<UserComment> findByIdWithDetails(@Param("commentId") Long commentId,
                                              @Param("replyStatus") CommentStatus replyStatus);

    /**
     * Finds comment by ID and author ID.
     *
     * @param commentId the comment ID
     * @param authorId  the author ID
     * @return optional comment
     */
    Optional<UserComment> findByIdAndAuthorId(Long commentId, Long authorId);

    /**
     * Updates comment like/dislike counts.
     *
     * @param commentId    the comment ID
     * @param likeCount    the new like count
     * @param dislikeCount the new dislike count
     */
    @Modifying(clearAutomatically = true, flushAutomatically = true)
    @Transactional
    @Query("UPDATE UserComment c SET c.likeCount = :likeCount, c.dislikeCount = :dislikeCount WHERE c.id = :commentId")
    void updateCommentCounts(@Param("commentId") Long commentId, @Param("likeCount") Integer likeCount,
                             @Param("dislikeCount") Integer dislikeCount);

    /**
     * Counts comments for posts in the given list (all statuses).
     */
    long countByPostIdIn(List<Long> postIds);

    /**
     * Counts comments for a single post with the given status (e.g. PUBLISHED only).
     */
    long countByPostIdAndStatus(@Param("postId") Long postId, @Param("status") CommentStatus status);

    /**
     * Counts comments for posts in the given list with the given status (e.g. PUBLISHED only).
     */
    long countByPostIdInAndStatus(@Param("postIds") List<Long> postIds, @Param("status") CommentStatus status);

    /**
     * Returns comment counts per post for the given post IDs and status (e.g. PUBLISHED only).
     * Each row is [postId, count]. Use for batch setting comment_count on post list responses.
     */
    @Query("SELECT c.postId, COUNT(c) FROM UserComment c WHERE c.postId IN :postIds AND c.status = :status GROUP BY c.postId")
    List<Object[]> countByPostIdInAndStatusGroupByPostId(@Param("postIds") List<Long> postIds,
                                                          @Param("status") CommentStatus status);
}