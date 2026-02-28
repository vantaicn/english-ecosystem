package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.Post;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.forum.InteractionType;
import java.util.Date;
import lombok.Data;

/**
 * DTO for post response.
 */
@Data
public class PostResponse {
    private Long id;
    private String title;
    private String content;
    
    @JsonProperty("topic_id")
    private Long topicId;
    
    @JsonProperty("author_id")
    private Long authorId;
    
    private String status;
    
    @JsonProperty("like_count")
    private Integer likeCount;
    
    @JsonProperty("dislike_count")
    private Integer dislikeCount;

    @JsonProperty("user_liked")
    private boolean userLiked;

    @JsonProperty("user_disliked")
    private boolean userDisliked;
    
    @JsonProperty("comment_count")
    private Integer commentCount;
    
    @JsonProperty("view_count")
    private Integer viewCount;
    
    private String slug;
    
    @JsonProperty("created_at")
    private Date createdAt;
    
    @JsonProperty("updated_at")
    private Date updatedAt;
    
    // Author information
    @JsonProperty("author")
    private AuthorInfo authorInfo;
    
    @Data
    public static class AuthorInfo {
        private Long id;
        private String fullname;
        private String email;
        private String avatarUrl;
        
        public static AuthorInfo fromUser(User user) {
            AuthorInfo authorInfo = new AuthorInfo();
            authorInfo.setId(user.getId());
            authorInfo.setFullname(user.getFullname());
            authorInfo.setEmail(user.getEmail());
            authorInfo.setAvatarUrl(user.getAvatarUrl());
            return authorInfo;
        }
    }
    
    /**
     * Creates PostResponse from Post entity.
     *
     * @param post the Post entity
     * @return PostResponse instance
     */
    public static PostResponse fromEntity(Post post) {
        PostResponse response = new PostResponse();
        response.setId(post.getId());
        response.setTitle(post.getTitle());
        response.setContent(post.getContent());
        response.setTopicId(post.getTopicId());
        response.setAuthorId(post.getAuthorId());
        response.setStatus(post.getStatus().toString());
        response.setLikeCount(post.getLikeCount());
        response.setDislikeCount(post.getDislikeCount());
        response.setCommentCount(post.getCommentCount());
        response.setViewCount(post.getViewCount());
        response.setSlug(post.getSlug());
        response.setCreatedAt(post.getCreatedAt());
        response.setUpdatedAt(post.getUpdatedAt());
        
        // Set author information if available
        if (post.getAuthor() != null) {
            response.setAuthorInfo(AuthorInfo.fromUser(post.getAuthor()));
        }

        response.setUserLiked(false);
        response.setUserDisliked(false);

        return response;
    }

    /**
     * Sets the current user's like/dislike state on this response.
     */
    public void setUserInteraction(InteractionType type) {
        if (type == null) {
            userLiked = false;
            userDisliked = false;
        } else {
            userLiked = (type == InteractionType.LIKE);
            userDisliked = (type == InteractionType.DISLIKE);
        }
    }
}
