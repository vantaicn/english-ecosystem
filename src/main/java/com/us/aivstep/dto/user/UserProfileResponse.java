package com.us.aivstep.dto.user;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.EStatus;
import java.time.Instant;
import java.util.Date;
import lombok.Data;

/**
 * DTO for user profile response.
 */
@Data
public class UserProfileResponse {
    private Long id;
    private String fullname;
    private String email;
    private String phone;
    private Integer streak;

    @JsonProperty("token_amount")
    private Integer tokenAmount;

    @JsonProperty("created_at")
    private Date createdAt;

    @JsonProperty("updated_at")
    private Date updatedAt;

    @JsonProperty("last_login")
    private Instant lastLogin;
    private String role;
    private EStatus status;

    @JsonProperty("avatar_url")
    private String avatarUrl;

    /**
     * Creates UserProfileResponse from User entity.
     *
     * @param user the User entity
     * @return UserProfileResponse instance
     */
    public static UserProfileResponse fromEntity(User user) {
        UserProfileResponse response = new UserProfileResponse();
        response.setId(user.getId());
        response.setFullname(user.getFullname());
        response.setEmail(user.getEmail());
        response.setPhone(user.getPhone());
        response.setStreak(user.getStreak());
        response.setTokenAmount(user.getTokenAmount());
        response.setCreatedAt(user.getCreatedAt());
        response.setUpdatedAt(user.getUpdatedAt());
        response.setLastLogin(user.getLastLogin());
        response.setRole(user.getRole().toString());
        response.setStatus(user.getStatus());
        response.setAvatarUrl(user.getAvatarUrl());
        return response;
    }
}
