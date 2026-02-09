package com.us.aivstep.dto.auth;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.dto.user.UserProfileResponse;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LoginResult {
    @JsonProperty("access_token")
    private String accessToken;
    
    @JsonProperty("refresh_token")
    private String refreshToken;
    
    private UserProfileResponse user;
    
    public String getAccessToken() {
        return accessToken;
    }
    
    public String getRefreshToken() {
        return refreshToken;
    }
    
    public UserProfileResponse getUser() {
        return user;
    }
}
