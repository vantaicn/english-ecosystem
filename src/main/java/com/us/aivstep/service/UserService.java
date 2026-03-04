package com.us.aivstep.service;

import com.us.aivstep.dto.auth.ChangePasswordRequest;
import com.us.aivstep.dto.user.UserListResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import org.springframework.data.domain.Pageable;
import org.springframework.web.multipart.MultipartFile;

/**
 * Service interface for user management operations.
 */
public interface UserService {

    void updateUserAvatar(Long userId, String imageUrl);

    /**
     * Updates user profile (fullname and/or avatar).
     *
     * @param userId   the ID of the user
     * @param fullname new fullname (nullable, skip if null)
     * @param avatar   avatar image file (nullable, skip if null)
     * @return updated UserProfileResponse
     */
    UserProfileResponse updateProfile(Long userId, String fullname, MultipartFile avatar);

    /**
     * Retrieves user profile by ID.
     *
     * @param userId the ID of the user
     * @return UserProfileResponse with user information
     */
    UserProfileResponse getProfile(Long userId);

    /**
     * Retrieves a paginated list of users.
     *
     * @param pageable pagination information
     * @return UserListResponse with paginated user list
     */
    UserListResponse getAllUsers(Pageable pageable);

    /**
     * Updates user status by ID (Admin only).
     *
     * @param userId the ID of the user
     * @param status the new status to set
     */
    void updateUserStatus(Long userId, com.us.aivstep.enums.user.EStatus status);

    /**
     * Retrieves user detail by ID (Admin only).
     *
     * @param userId the ID of the user
     * @return UserProfileResponse with user information
     */
    UserProfileResponse getUserDetailById(Long userId);

    /**
     * Changes password of the currently authenticated user.
     *
     * @param userId  the ID of the user
     * @param request change password details
     */
    void changePassword(Long userId, ChangePasswordRequest request);
}
