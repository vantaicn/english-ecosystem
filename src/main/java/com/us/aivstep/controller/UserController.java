package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.ERROR_RETRIEVING_USERS;
import static com.us.aivstep.constant.Message.PROFILE_VIEW_SUCCESS;
import static com.us.aivstep.constant.Message.USER_LIST_SUCCESS;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.user.UserListResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.Map;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * Controller for user management operations.
 */
@RestController
@RequestMapping("/api/v1/users")
@Tag(name = "User Management", description = "APIs for user profile management")
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    /**
     * Retrieves user profile by ID.
     */
    @Operation(summary = "Get user profile",
        description = "Retrieves user profile information by user ID")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Profile retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UserProfileResponse.class))),
        @ApiResponse(responseCode = "404", description = "User not found",
            content = @Content)
    })
    @GetMapping("/profile")
    public ResponseEntity<?> getProfile() {
        // Get userId from token
        Long userId = AuthUtil.getCurrentUserId();

        UserProfileResponse userProfile = userService.getProfile(userId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PROFILE_VIEW_SUCCESS);
        response.put("data", userProfile);
        return ResponseEntity.ok(response);
    }

    /**
     * Retrieves a paginated list of users.
     */
    @Operation(summary = "Get all users",
        description = "Retrieves a paginated list of all users")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Users retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UserListResponse.class)))
    })
    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping
    public ResponseEntity<?> getAllUsers(
        @Parameter(description = "Page number (0-based)", example = "0")
        @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10")
        @RequestParam(defaultValue = "10") Integer size) {

        Map<String, Object> response = new HashMap<>();
        try {
            Pageable pageable = PageRequest.of(page - 1, size);
            UserListResponse userList = userService.getAllUsers(pageable);
            response.put("message", USER_LIST_SUCCESS);
            response.put("data", userList);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("message", ERROR_RETRIEVING_USERS);
            response.put("data", null);
            return ResponseEntity.internalServerError().body(response);
        }
    }
}
