package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.AVATAR_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.ERROR_RETRIEVING_USERS;
import static com.us.aivstep.constant.Message.PROFILE_VIEW_SUCCESS;
import static com.us.aivstep.constant.Message.USER_LIST_SUCCESS;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.user.UserListResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.service.FirebaseStorageService;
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
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.server.ResponseStatusException;

/**
 * Controller for user management operations.
 */
@RestController
@RequestMapping("/api/v1/users")
@Tag(name = "User Management", description = "APIs for user profile management")
public class UserController {

    private final UserService userService;
    private final FirebaseStorageService firebaseStorageService;

    public UserController(
        UserService userService,
        FirebaseStorageService firebaseStorageService
    ) {
        this.userService = userService;
        this.firebaseStorageService = firebaseStorageService;
    }

    /**
     * Updates the avatar of the currently authenticated user.
     *
     * @param file the avatar image file to be uploaded
     * @return ResponseEntity containing the success message and the uploaded image URL
     */
    @Operation(summary = "Update user avatar",
        description = "Allows the currently authenticated user to upload and update their avatar image.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Avatar updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(example = "{ \"message\": \"Avatar updated successfully\", "
                    + "\"data\": \"<image_url>\" }"))),
        @ApiResponse(responseCode = "500", description = "Error uploading avatar",
            content = @Content(mediaType = "application/json",
                schema = @Schema(example = "{ \"message\": \"Error uploading avatar: <error_message>\", "
                    + "\"data\": null }")))
    })
    @PutMapping(value = "/avatar",
        consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<?> updateAvatar(
        @Parameter(description = "Avatar file",
            content = @Content(schema = @Schema(type = "string", format = "binary")))
        @RequestParam("file") MultipartFile file) {
        try {
            Long id = AuthUtil.getCurrentUserId();
            String imageUrl = firebaseStorageService.uploadFile(file);
            userService.updateUserAvatar(id, imageUrl);

            Map<String, Object> response = new HashMap<>();
            response.put("message", AVATAR_UPDATE_SUCCESS);
            response.put("data", imageUrl);

            return ResponseEntity.ok(response);
        } catch (ResponseStatusException e) {
            throw new ResponseStatusException(e.getStatusCode(), e.getReason());
        } catch (Exception e) {
            Map<String, Object> response = new HashMap<>();
            response.put("message", "Error uploading avatar: " + e.getMessage());
            response.put("data", null);
            return ResponseEntity.internalServerError().body(response);
        }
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
