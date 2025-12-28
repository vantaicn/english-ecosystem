package com.us.aivstep.dto.auth;

import com.us.aivstep.dto.user.UserProfileResponse;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LoginResult {
    private String accessToken;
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
