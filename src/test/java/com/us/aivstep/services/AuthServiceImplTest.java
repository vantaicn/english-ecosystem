package com.us.aivstep.services;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.auth.LoginRequest;
import com.us.aivstep.dto.auth.LoginResult;
import com.us.aivstep.dto.auth.RegisterRequest;
import com.us.aivstep.dto.auth.TokenResponse;
import com.us.aivstep.dto.auth.UserResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.repository.TokenTransactionRepository;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.NotificationService;
import com.us.aivstep.service.SettingService;
import com.us.aivstep.service.UserService;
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

    @Mock
    private UserService userService;

    @Mock
    private SettingService settingService;

    @Mock
    private TokenTransactionRepository tokenTransactionRepo;

    @Mock
    private NotificationService notificationService;

    @InjectMocks
    private AuthServiceImpl authService;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testRegister_UsernameAlreadyExists_ThenThrowException() {
        RegisterRequest req = new RegisterRequest("Existing User", "email@example.com", "password", "1234567890");
        when(userRepo.findByFullname(req.getFullname())).thenReturn(Optional.of(new User()));

        ResponseStatusException exception =
            assertThrows(ResponseStatusException.class, () -> authService.register(req));
        assertEquals(HttpStatus.CONFLICT, exception.getStatusCode());
        assertEquals(FULLNAME_ALREADY_EXISTS, exception.getReason());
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
        RegisterRequest req = new RegisterRequest("New User", "new@example.com", "password", "1234567890");
        when(userRepo.findByFullname(req.getFullname())).thenReturn(Optional.empty());
        when(userRepo.findByEmail(req.getEmail())).thenReturn(Optional.empty());
        when(settingService.getApplicationParameters()).thenReturn(new com.us.aivstep.dto.setting.ApplicationParametersResponse(0.8, 1000));
        when(encoder.encode(req.getPassword())).thenReturn("encodedPassword");
        when(userRepo.save(any(User.class))).thenAnswer(invocation -> {
            User saved = invocation.getArgument(0);
            saved.setId(1L);
            return saved;
        });

        UserResponse response = authService.register(req);

        assertNotNull(response);
        assertEquals(req.getFullname(), response.getFullname());
        verify(userRepo, times(1)).save(any(User.class));
    }

    @Test
    void testLogin_InvalidCredentials_ThenThrowException() {
        LoginRequest req = new LoginRequest("user@example.com", "wrongPassword");
        User user = User.builder()
            .fullname("Test User")
            .email("user@example.com")
            .password("encodedPassword")
            .role(ERole.USER)
            .build();
        when(userRepo.findByEmail(req.getEmail())).thenReturn(Optional.of(user));
        when(encoder.matches(req.getPassword(), user.getPassword())).thenReturn(false);

        ResponseStatusException exception = assertThrows(ResponseStatusException.class, () -> authService.login(req));
        assertEquals(HttpStatus.UNAUTHORIZED, exception.getStatusCode());
        assertEquals(INVALID_CREDENTIALS, exception.getReason());
    }

    @Test
    void testLogin_Success_ThenReturnTokenResponse() {
        LoginRequest req = new LoginRequest("user@example.com", "password");
        User user = User.builder()
            .fullname("Test User")
            .email("user@example.com")
            .password("encodedPassword")
            .role(ERole.USER)
            .build();
        UserProfileResponse userProfile = new UserProfileResponse();
        userProfile.setId(1L);
        userProfile.setFullname("Test User");
        userProfile.setEmail("user@example.com");
        
        when(userRepo.findByEmail(req.getEmail())).thenReturn(Optional.of(user));
        when(encoder.matches(req.getPassword(), user.getPassword())).thenReturn(true);
        when(jwtUtil.generateAccessToken(anyString(), anyString())).thenReturn("accessToken");
        when(jwtUtil.generateRefreshToken(anyString(), anyString())).thenReturn("refreshToken");
        when(userService.getProfile(user.getId())).thenReturn(userProfile);

        LoginResult response = authService.login(req);

        assertNotNull(response);
        assertEquals("accessToken", response.getAccessToken());
        assertEquals("refreshToken", response.getRefreshToken());
        assertNotNull(response.getUser());
        assertEquals("Test User", response.getUser().getFullname());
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
        when(claims.getSubject()).thenReturn("user@example.com");
        when(claims.get("role", String.class)).thenReturn("USER");
        when(jwtUtil.generateAccessToken(anyString(), anyString())).thenReturn("newAccessToken");

        TokenResponse response = authService.refreshToken("validToken");

        assertNotNull(response);
        assertEquals("newAccessToken", response.getAccessToken());
    }
}
