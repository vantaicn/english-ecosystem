package com.us.aivstep.service;

import com.us.aivstep.dto.auth.AuthTokens;
import com.us.aivstep.dto.auth.LoginRequest;
import com.us.aivstep.dto.auth.LoginResponse;
import com.us.aivstep.dto.auth.RegisterRequest;
import com.us.aivstep.dto.auth.TokenResponse;
import com.us.aivstep.dto.auth.UserResponse;

public interface AuthService {
    UserResponse register(RegisterRequest req);

    LoginResponse login(LoginRequest req);

    public TokenResponse refreshToken(String refreshToken);
}
