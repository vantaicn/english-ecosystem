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
     * Finds comments by post ID.
     *
     * @param postId the post ID
     * @return list of comments for the post
     */
    List<UserComment> findByPostId(Long postId);

    /**
     * Finds comments by post ID and status.
     *
     * @param postId the post ID
     * @param status the comment status
     * @return list of comments for the post with the status
     */
    List<UserComment> findByPostIdAndStatus(Long postId, CommentStatus status);

    /**
     * Finds parent comments (comments without parent) for a post.
     *
     * @param postId the post ID
     * @param status the comment status
     * @return list of parent comments
     */
    @Query("SELECT c FROM UserComment c " +
        "LEFT JOIN FETCH c.author " +
        "LEFT JOIN FETCH c.replies r " +
        "LEFT JOIN FETCH r.author " +
        "WHERE c.postId = :postId AND c.parentCommentId IS NULL AND c.status = :status " +
        "ORDER BY c.createdAt ASC")
    List<UserComment> findParentCommentsByPostIdAndStatus(@Param("postId") Long postId,
                                                          @Param("status") CommentStatus status);

    /**
     * Finds comments by author ID.
     *
     * @param authorId the author ID
     * @return list of comments by the author
     */
    List<UserComment> findByAuthorId(Long authorId);

    /**
     * Finds comments by author ID and status.
     *
     * @param authorId the author ID
     * @param status   the comment status
     * @return list of comments by the author with the status
     */
    List<UserComment> findByAuthorIdAndStatus(Long authorId, CommentStatus status);

    /**
     * Finds replies to a specific comment.
     *
     * @param parentCommentId the parent comment ID
     * @param status          the comment status
     * @return list of replies
     */
    @Query("SELECT c FROM UserComment c " +
        "LEFT JOIN FETCH c.author " +
        "WHERE c.parentCommentId = :parentCommentId AND c.status = :status " +
        "ORDER BY c.createdAt ASC")
    List<UserComment> findRepliesByParentCommentIdAndStatus(@Param("parentCommentId") Long parentCommentId,
                                                            @Param("status") CommentStatus status);

    /**
     * Finds comment by ID with author and replies.
     *
     * @param commentId the comment ID
     * @return optional comment with author and replies
     */
    @Query("SELECT c FROM UserComment c " +
        "LEFT JOIN FETCH c.author " +
        "LEFT JOIN FETCH c.replies r " +
        "LEFT JOIN FETCH r.author " +
        "WHERE c.id = :commentId")
    Optional<UserComment> findByIdWithDetails(@Param("commentId") Long commentId);

    /**
     * Finds comment by ID and author ID.
     *
     * @param commentId the comment ID
     * @param authorId  the author ID
     * @return optional comment
     */
    Optional<UserComment> findByIdAndAuthorId(Long commentId, Long authorId);

    /**
     * Counts comments by post ID.
     *
     * @param postId the post ID
     * @return number of comments for the post
     */
    long countByPostId(Long postId);

    /**
     * Counts comments by post ID and status.
     *
     * @param postId the post ID
     * @param status the comment status
     * @return number of comments for the post with the status
     */
    long countByPostIdAndStatus(Long postId, CommentStatus status);

    /**
     * Counts replies to a specific comment.
     *
     * @param parentCommentId the parent comment ID
     * @return number of replies
     */
    long countByParentCommentId(Long parentCommentId);

    /**
     * Counts replies to a specific comment with status.
     *
     * @param parentCommentId the parent comment ID
     * @param status          the comment status
     * @return number of replies with the status
     */
    long countByParentCommentIdAndStatus(Long parentCommentId, CommentStatus status);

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
}