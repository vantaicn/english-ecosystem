package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.CHANGE_PASSWORD_SUCCESS;
import static com.us.aivstep.constant.Message.ERROR_RETRIEVING_USERS;
import static com.us.aivstep.constant.Message.PROFILE_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.PROFILE_VIEW_SUCCESS;
import static com.us.aivstep.constant.Message.USER_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.USER_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.USER_STATUS_UPDATE_SUCCESS;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.auth.ChangePasswordRequest;
import com.us.aivstep.dto.user.UpdateUserStatusRequest;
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
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

/**
 * Controller for user management operations.
 */
@RestController
@RequestMapping("/api/v1/users")
@Tag(name = "02. User Management", description = "APIs for user profile management")
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    /**
     * Retrieves profile of the currently authenticated user (same as GET /api/v1/auth/me).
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
    public ResponseEntity<?> getCurrentUserProfile() {
        Long userId = AuthUtil.getCurrentUserId();
        UserProfileResponse userProfile = userService.getProfile(userId);
        Map<String, Object> response = new HashMap<>();
        response.put("message", PROFILE_VIEW_SUCCESS);
        response.put("data", userProfile);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates profile of the currently authenticated user (fullname and/or avatar).
     */
    @Operation(summary = "Update current user profile",
        description = "Updates the fullname and/or avatar of the currently authenticated user. "
            + "Send as multipart/form-data. Both fields are optional.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Profile updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UserProfileResponse.class))),
        @ApiResponse(responseCode = "401", description = "Unauthorized - Invalid or missing token",
            content = @Content),
        @ApiResponse(responseCode = "500", description = "Failed to upload avatar image",
            content = @Content)
    })
    @PutMapping(value = "/me", consumes = "multipart/form-data")
    public ResponseEntity<?> updateCurrentUserProfile(
        @Parameter(description = "New fullname")
        @RequestPart(value = "fullname", required = false) String fullname,
        @Parameter(description = "Avatar image file")
        @RequestPart(value = "avatar", required = false) MultipartFile avatar) {

        Long userId = AuthUtil.getCurrentUserId();
        UserProfileResponse updatedProfile = userService.updateProfile(userId, fullname, avatar);

        Map<String, Object> response = new HashMap<>();
        response.put("message", PROFILE_UPDATE_SUCCESS);
        response.put("data", updatedProfile);
        return ResponseEntity.ok(response);
    }

    /**
     * Changes password of the currently authenticated user.
     */
    @Operation(summary = "Change password",
        description = "Changes the password of the currently authenticated user. "
            + "Requires current password, new password, and confirm password.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Password changed successfully"),
        @ApiResponse(responseCode = "400",
            description = "Current password incorrect or passwords don't match",
            content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @PostMapping("/me/change-password")
    public ResponseEntity<?> changePassword(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Change password details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = ChangePasswordRequest.class))
        )
        @Valid @RequestBody ChangePasswordRequest request) {

        Long userId = AuthUtil.getCurrentUserId();
        userService.changePassword(userId, request);

        Map<String, Object> response = new HashMap<>();
        response.put("message", CHANGE_PASSWORD_SUCCESS);
        response.put("data", null);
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
        @Parameter(description = "Page number (1-based)", example = "1")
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

    /**
     * Updates user status by ID (Admin only).
     */
    @Operation(summary = "Update user status",
        description = "Updates the status of a user by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "User status updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UserProfileResponse.class))),
        @ApiResponse(responseCode = "404", description = "User not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/{id}/status")
    public ResponseEntity<?> updateUserStatus(
        @Parameter(description = "User ID", required = true, example = "1")
        @PathVariable Long id,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "User status update request",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdateUserStatusRequest.class))
        )
        @Valid @RequestBody UpdateUserStatusRequest request) {

        userService.updateUserStatus(id, request.getStatus());
        UserProfileResponse userProfile = userService.getUserDetailById(id);

        Map<String, Object> response = new HashMap<>();
        response.put("message", USER_STATUS_UPDATE_SUCCESS);
        response.put("data", userProfile);
        return ResponseEntity.ok(response);
    }

    /**
     * Retrieves user detail by ID (Admin only).
     */
    @Operation(summary = "Get user detail by ID",
        description = "Retrieves detailed user information by user ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "User detail retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UserProfileResponse.class))),
        @ApiResponse(responseCode = "404", description = "User not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/{id}")
    public ResponseEntity<?> getUserDetailById(
        @Parameter(description = "User ID", required = true, example = "1")
        @PathVariable Long id) {

        UserProfileResponse userProfile = userService.getUserDetailById(id);
        Map<String, Object> response = new HashMap<>();
        response.put("message", USER_DETAIL_SUCCESS);
        response.put("data", userProfile);
        return ResponseEntity.ok(response);
    }
}
