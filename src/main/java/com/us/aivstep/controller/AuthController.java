package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.LOGIN_SUCCESS;
import static com.us.aivstep.constant.Message.PROFILE_VIEW_SUCCESS;
import static com.us.aivstep.constant.Message.REGISTER_SUCCESS;
import static com.us.aivstep.constant.Message.TOKEN_REFRESH_SUCCESS;
import static com.us.aivstep.constant.Message.USER_VERIFIED_SUCCESS;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.auth.LoginRequest;
import com.us.aivstep.dto.auth.LoginResponse;
import com.us.aivstep.dto.auth.LoginResult;
import com.us.aivstep.dto.auth.RegisterRequest;
import com.us.aivstep.dto.auth.TokenResponse;
import com.us.aivstep.dto.auth.UserResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.service.AuthService;
import com.us.aivstep.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/v1/auth")
@Tag(name = "01. Authentication", description = "APIs for user registration, login and token refresh")
public class AuthController {
    private final AuthService authService;
    private final UserService userService;

    public AuthController(AuthService authService, UserService userService) {
        this.authService = authService;
        this.userService = userService;
    }

    @Operation(summary = "Register a new user",
        description = "Creates a new user account with the provided information")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Registration successful",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UserResponse.class))),
        @ApiResponse(responseCode = "409", description = "Conflict - Username or email already exists",
            content = @Content)
    })
    @PostMapping("/register")
    public ResponseEntity<?> register(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "User registration details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = RegisterRequest.class))
        )
        @Valid @RequestBody RegisterRequest req) {
        Map<String, Object> response = new HashMap<>();
        try {
            UserResponse user = authService.register(req);
            response.put("message", REGISTER_SUCCESS);
            response.put("data", user);
            return ResponseEntity.ok(response);
        } catch (ResponseStatusException e) {
            response.put("message", e.getReason());
            response.put("data", null);
            return ResponseEntity.status(e.getStatusCode()).body(response);
        }
    }

    @Operation(summary = "Login a user",
        description = "Authenticates a user and returns access token with user profile")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Login successful",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = LoginResponse.class))),
        @ApiResponse(responseCode = "401", description = "Invalid credentials",
            content = @Content),
        @ApiResponse(responseCode = "405", description = "Verification code is not expire but do not verify",
            content = @Content),
        @ApiResponse(responseCode = "406", description = "Verification code is expired",
            content = @Content)
    })
    @PostMapping("/login")
    public ResponseEntity<?> login(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Login credentials",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = LoginRequest.class))
        )
        @Valid @RequestBody LoginRequest req,
        HttpServletResponse response) {
        Map<String, Object> responseBody = new HashMap<>();
        try {
            LoginResult loginResult = authService.login(req);
            
            // Set refresh token in HTTP-only cookie
            Cookie refreshTokenCookie = new Cookie("refresh_token", loginResult.getRefreshToken());
            refreshTokenCookie.setHttpOnly(true);
            refreshTokenCookie.setSecure(false); // Set to true in production with HTTPS
            refreshTokenCookie.setPath("/");
            refreshTokenCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
            response.addCookie(refreshTokenCookie);
            
            // Create response with only access token and user (no refresh token in body)
            LoginResponse loginResponse = new LoginResponse(loginResult.getAccessToken(), loginResult.getUser());
            
            responseBody.put("message", LOGIN_SUCCESS);
            responseBody.put("data", loginResponse);
            return ResponseEntity.ok(responseBody);
        } catch (ResponseStatusException e) {
            responseBody.put("message", e.getReason());
            responseBody.put("data", null);
            return ResponseEntity.status(e.getStatusCode()).body(responseBody);
        }
    }

    @Operation(summary = "Refresh JWT token", description = "Refreshes access token using refresh token from cookie")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Token refreshed successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = TokenResponse.class))),
        @ApiResponse(responseCode = "401", description = "Invalid or expired refresh token",
            content = @Content)
    })
    @PostMapping("/refresh-token")
    public ResponseEntity<?> refreshToken(HttpServletRequest request) {
        Map<String, Object> responseBody = new HashMap<>();
        
        // Get refresh token from cookie
        String refreshToken = null;
        if (request.getCookies() != null) {
            for (Cookie cookie : request.getCookies()) {
                if ("refresh_token".equals(cookie.getName())) {
                    refreshToken = cookie.getValue();
                    break;
                }
            }
        }
        
        if (refreshToken == null) {
            responseBody.put("message", "Refresh token not found");
            responseBody.put("data", null);
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(responseBody);
        }
        
        TokenResponse tokens = authService.refreshToken(refreshToken);
        responseBody.put("message", TOKEN_REFRESH_SUCCESS);
        responseBody.put("data", tokens);
        return ResponseEntity.ok(responseBody);
    }

    /**
     * Get current user profile.
     */
    @Operation(summary = "Get current user profile",
        description = "Retrieves profile information for the currently authenticated user")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Profile retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UserProfileResponse.class))),
        @ApiResponse(responseCode = "401", description = "Unauthorized - Invalid or missing token",
            content = @Content)
    })
    @GetMapping("/me")
    public ResponseEntity<?> getProfile() {
        Long userId = AuthUtil.getCurrentUserId();
        UserProfileResponse userProfile = userService.getProfile(userId);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", PROFILE_VIEW_SUCCESS);
        response.put("data", userProfile);
        return ResponseEntity.ok(response);
    }

    @Operation(
        summary = "Verify user account",
        description = "Verifies user account using verification code"
    )
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "User verified successfully"),
        @ApiResponse(responseCode = "406", description = "Verification code is expired"),
        @ApiResponse(responseCode = "404", description = "Invalid or expired verification code"),
    })
    @GetMapping("/{code}")
    public ResponseEntity<?> verifyAccount(
        @PathVariable String code
    ) {
        authService.verification(code);

        return ResponseEntity.ok(
            Map.of(
                "message", USER_VERIFIED_SUCCESS,
                "data", ""
            )
        );
    }

    @Operation(
        summary = "Reset password",
        description = "Generate a new random password when user forgets their password."
    )
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Send mail successfully"),
        @ApiResponse(responseCode = "404", description = "Email not found"),
    })
    @PostMapping("/forgot-password/{email}")
    public ResponseEntity<?> forgot(@PathVariable String email) {
        authService.forgotPassword(email);
        return ResponseEntity.ok().build();
    }

    @Operation(
        summary = "Send verification mail.",
        description = "Resend a verification mail when user had not verified their account yet."
    )
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Send mail successfully"),
        @ApiResponse(responseCode = "400", description = "Account status is invalid"),
        @ApiResponse(responseCode = "404", description = "Email not found"),
    })
    @PostMapping("/verification/{email}")
    public ResponseEntity<?> sendVerificationMail(@PathVariable String email) {
        authService.sendVerificationMail(email);
        return ResponseEntity.ok().build();
    }
}
