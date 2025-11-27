package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.USER_NOT_FOUND;

import com.us.aivstep.dto.user.UserListResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of UserService for user management operations.
 */
@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;

    @Autowired
    public UserServiceImpl(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Transactional
    public void updateUserAvatar(Long userId, String imageUrl) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
        user.setAvatarUrl(imageUrl);
        userRepository.save(user);
    }

    /**
     * Retrieves user profile by ID.
     *
     * @param userId the ID of the user
     * @return UserProfileResponse with user information
     */
    @Override
    public UserProfileResponse getProfile(Long userId) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
        return UserProfileResponse.fromEntity(user);
    }

    /**
     * Retrieves a paginated list of users.
     *
     * @param pageable pagination information
     * @return UserListResponse with paginated user list
     */
    @Override
    public UserListResponse getAllUsers(Pageable pageable) {
        Page<User> userPage = userRepository.findAll(pageable);
        return UserListResponse.fromEntities(
            userPage.getContent(),
            (int) userPage.getTotalElements(),
            userPage.getTotalPages(),
            userPage.getNumber() + 1,
            userPage.getSize()
        );
    }

    /**
     * Updates user status by ID (Admin only).
     *
     * @param userId the ID of the user
     * @param status the new status to set
     */
    @Override
    @Transactional
    public void updateUserStatus(Long userId, com.us.aivstep.enums.user.EStatus status) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
        user.setStatus(status);
        userRepository.save(user);
    }

    /**
     * Retrieves user detail by ID (Admin only).
     *
     * @param userId the ID of the user
     * @return UserProfileResponse with user information
     */
    @Override
    @Transactional(readOnly = true)
    public UserProfileResponse getUserDetailById(Long userId) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
        return UserProfileResponse.fromEntity(user);
    }
}
