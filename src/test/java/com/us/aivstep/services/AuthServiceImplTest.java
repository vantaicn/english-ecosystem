package com.us.aivstep.services;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.auth.LoginRequest;
import com.us.aivstep.dto.auth.RegisterRequest;
import com.us.aivstep.dto.auth.TokenResponse;
import com.us.aivstep.dto.auth.UserResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.impl.AuthServiceImpl;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.ExpiredJwtException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.server.ResponseStatusException;

import java.util.Optional;

import static com.us.aivstep.constant.Message.*;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class AuthServiceImplTest {

    @Mock
    private UserRepository userRepo;

    @Mock
    private PasswordEncoder encoder;

    @Mock
    private JwtUtil jwtUtil;

    @InjectMocks
    private AuthServiceImpl authService;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testRegister_UsernameAlreadyExists_ThenThrowException() {
        RegisterRequest req = new RegisterRequest("existingUser", "email@example.com", "password", "1234567890");
        when(userRepo.findByUsername(req.getUsername())).thenReturn(Optional.of(new User()));

        ResponseStatusException exception =
            assertThrows(ResponseStatusException.class, () -> authService.register(req));
        assertEquals(HttpStatus.CONFLICT, exception.getStatusCode());
        assertEquals(USERNAME_ALREADY_EXISTS, exception.getReason());
    }

    @Test
    void testRegister_EmailAlreadyExists_ThenThrowException() {
        RegisterRequest req = new RegisterRequest("newUser", "existing@example.com", "password", "1234567890");
        when(userRepo.findByEmail(req.getEmail())).thenReturn(Optional.of(new User()));

        ResponseStatusException exception =
            assertThrows(ResponseStatusException.class, () -> authService.register(req));
        assertEquals(HttpStatus.CONFLICT, exception.getStatusCode());
        assertEquals(EMAIL_ALREADY_EXISTS, exception.getReason());
    }

    @Test
    void testRegister_Success_ThenReturnUserResponse() {
        RegisterRequest req = new RegisterRequest("newUser", "new@example.com", "password", "1234567890");
        when(userRepo.findByUsername(req.getUsername())).thenReturn(Optional.empty());
        when(userRepo.findByEmail(req.getEmail())).thenReturn(Optional.empty());
        when(encoder.encode(req.getPassword())).thenReturn("encodedPassword");
        when(userRepo.save(any(User.class))).thenAnswer(invocation -> invocation.getArgument(0));

        UserResponse response = authService.register(req);

        assertNotNull(response);
        assertEquals(req.getUsername(), response.getUsername());
        verify(userRepo, times(1)).save(any(User.class));
    }

    @Test
    void testLogin_InvalidCredentials_ThenThrowException() {
        LoginRequest req = new LoginRequest("user", "wrongPassword");
        User user = User.builder()
            .username("user")
            .password("encodedPassword")
            .role(ERole.USER)
            .build();
        when(userRepo.findByUsername(req.getUsername())).thenReturn(Optional.of(user));
        when(encoder.matches(req.getPassword(), user.getPassword())).thenReturn(false);

        ResponseStatusException exception = assertThrows(ResponseStatusException.class, () -> authService.login(req));
        assertEquals(HttpStatus.UNAUTHORIZED, exception.getStatusCode());
        assertEquals(INVALID_CREDENTIALS, exception.getReason());
    }

    @Test
    void testLogin_Success_ThenReturnTokenResponse() {
        LoginRequest req = new LoginRequest("user", "password");
        User user = User.builder()
            .username("user")
            .password("encodedPassword")
            .role(ERole.USER)
            .build();
        when(userRepo.findByUsername(req.getUsername())).thenReturn(Optional.of(user));
        when(encoder.matches(req.getPassword(), user.getPassword())).thenReturn(true);
        when(jwtUtil.generateAccessToken(anyString(), anyString())).thenReturn("accessToken");
        when(jwtUtil.generateRefreshToken(anyString(), anyString())).thenReturn("refreshToken");

        TokenResponse response = authService.login(req);

        assertNotNull(response);
        assertEquals("accessToken", response.getAccessToken());
        assertEquals("refreshToken", response.getRefreshToken());
        verify(userRepo, times(1)).save(user);
    }

    @Test
    void testRefreshToken_ExpiredToken_ThenThrowException() {
        when(jwtUtil.parseToken("expiredToken")).thenThrow(new ExpiredJwtException(null, null, "Token expired"));

        ResponseStatusException exception =
            assertThrows(ResponseStatusException.class, () -> authService.refreshToken("expiredToken"));
        assertEquals(HttpStatus.UNAUTHORIZED, exception.getStatusCode());
        assertEquals(REFRESH_TOKEN_EXPIRED, exception.getReason());
    }

    @Test
    void testRefreshToken_Success_ThenReturnTokenResponse() {
        Claims claims = mock(Claims.class);
        when(jwtUtil.parseToken("validToken")).thenReturn(claims);
        when(claims.getSubject()).thenReturn("user");
        when(claims.get("role", String.class)).thenReturn("USER");
        when(jwtUtil.generateAccessToken(anyString(), anyString())).thenReturn("newAccessToken");
        when(jwtUtil.generateRefreshToken(anyString(), anyString())).thenReturn("newRefreshToken");

        TokenResponse response = authService.refreshToken("validToken");

        assertNotNull(response);
        assertEquals("newAccessToken", response.getAccessToken());
        assertEquals("newRefreshToken", response.getRefreshToken());
    }
}
