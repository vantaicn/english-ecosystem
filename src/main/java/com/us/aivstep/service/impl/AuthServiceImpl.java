package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.EMAIL_ALREADY_EXISTS;
import static com.us.aivstep.constant.Message.INVALID_CREDENTIALS;
import static com.us.aivstep.constant.Message.INVALID_REFRESH_TOKEN;
import static com.us.aivstep.constant.Message.REFRESH_TOKEN_EXPIRED;
import static com.us.aivstep.constant.Message.USERNAME_ALREADY_EXISTS;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.auth.LoginRequest;
import com.us.aivstep.dto.auth.RegisterRequest;
import com.us.aivstep.dto.auth.TokenResponse;
import com.us.aivstep.dto.auth.UserResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.enums.user.EStatus;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.AuthService;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.ExpiredJwtException;
import java.time.Instant;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class AuthServiceImpl implements AuthService {
    private final UserRepository userRepo;
    private final PasswordEncoder encoder;
    private final JwtUtil jwtUtil;

    public AuthServiceImpl(UserRepository userRepo, PasswordEncoder encoder, JwtUtil jwtUtil) {
        this.userRepo = userRepo;
        this.encoder = encoder;
        this.jwtUtil = jwtUtil;
    }

    public UserResponse register(RegisterRequest req) {
        if (userRepo.findByUsername(req.getUsername()).isPresent()) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, USERNAME_ALREADY_EXISTS);
        }
        if (userRepo.findByEmail(req.getEmail()).isPresent()) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, EMAIL_ALREADY_EXISTS);
        }
        User user = User.builder()
            .username(req.getUsername())
            .email(req.getEmail())
            .phone(req.getPhone())
            .password(encoder.encode(req.getPassword()))
            .role(ERole.USER)
            .status(EStatus.ACTIVE)
            .build();
        user = userRepo.save(user);
        UserResponse userResponse = UserResponse.fromEntity(user);
        return userResponse;
    }

    public TokenResponse login(LoginRequest req) {
        User user = userRepo.findByUsername(req.getUsername())
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.UNAUTHORIZED, INVALID_CREDENTIALS));

        if (!encoder.matches(req.getPassword(), user.getPassword())) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, INVALID_CREDENTIALS);
        }

        String accessToken = jwtUtil.generateAccessToken(user.getUsername(), user.getRole().toString());
        String refreshToken = jwtUtil.generateRefreshToken(user.getUsername(), user.getRole().toString());

        user.setLastLogin(Instant.now());
        userRepo.save(user);

        return new TokenResponse(accessToken, refreshToken);
    }

    public TokenResponse refreshToken(String refreshToken) {
        try {
            Claims claims = jwtUtil.parseToken(refreshToken);
            String username = claims.getSubject();
            String role = claims.get("role", String.class);

            String newAccess = jwtUtil.generateAccessToken(username, role);
            String newRefresh = jwtUtil.generateRefreshToken(username, role);

            return new TokenResponse(newAccess, newRefresh);
        } catch (ExpiredJwtException ex) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, REFRESH_TOKEN_EXPIRED);
        } catch (Exception ex) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, INVALID_REFRESH_TOKEN);
        }
    }
}
