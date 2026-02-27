package com.us.aivstep.service;

import com.us.aivstep.dto.auth.LoginRequest;
import com.us.aivstep.dto.auth.LoginResult;
import com.us.aivstep.dto.auth.RegisterRequest;
import com.us.aivstep.dto.auth.TokenResponse;
import com.us.aivstep.dto.auth.UserResponse;

public interface AuthService {
    UserResponse register(RegisterRequest req);

    LoginResult login(LoginRequest req);

    TokenResponse refreshToken(String refreshToken);

    void verification(String code);

    void forgotPassword(String email);

    void sendVerificationMail(String email);
}
