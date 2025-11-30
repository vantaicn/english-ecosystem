package com.us.aivstep.dto.auth;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.EStatus;
import java.time.Instant;
import java.util.Date;
import lombok.Data;

@Data
public class UserResponse {
    private Long id;
    private String fullname;
    private String email;
    private String phone;
    private Integer streak;
    @JsonProperty("created_at")
    private Date createdAt;
    @JsonProperty("updated_at")
    private Date updatedAt;
    @JsonProperty("last_login")
    private Instant lastLogin;
    private String role;
    private EStatus status;

    public static UserResponse fromEntity(User user) {
        UserResponse userResponse = new UserResponse();
        userResponse.setId(user.getId());
        userResponse.setFullname(user.getFullname());
        userResponse.setEmail(user.getEmail());
        userResponse.setPhone(user.getPhone());
        userResponse.setStreak(user.getStreak());
        userResponse.setCreatedAt(user.getCreatedAt());
        userResponse.setUpdatedAt(user.getUpdatedAt());
        userResponse.setLastLogin(user.getLastLogin());
        userResponse.setRole(user.getRole().toString());
        userResponse.setStatus(user.getStatus());
        return userResponse;
    }
}
