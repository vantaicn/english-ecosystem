package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.CURRENT_PASSWORD_INCORRECT;
import static com.us.aivstep.constant.Message.PASSWORD_CONFIRM_MISMATCH;
import static com.us.aivstep.constant.Message.USER_NOT_FOUND;

import com.us.aivstep.dto.auth.ChangePasswordRequest;
import com.us.aivstep.dto.user.UserListResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.UserService;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.Instant;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of UserService for user management operations.
 */
@Service
public class UserServiceImpl implements UserService {

    private static final String PROFILE_IMAGE_DIR = "uploads/images/profile";

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    @Autowired
    public UserServiceImpl(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Transactional
    public void updateUserAvatar(Long userId, String imageUrl) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));
        user.setAvatarUrl(imageUrl);
        userRepository.save(user);
    }

    @Override
    @Transactional
    public UserProfileResponse updateProfile(Long userId, String fullname, MultipartFile avatar) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));

        if (fullname != null && !fullname.isBlank()) {
            user.setFullname(fullname);
        }

        if (avatar != null && !avatar.isEmpty()) {
            try {
                Path uploadPath = Paths.get(PROFILE_IMAGE_DIR);
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }

                String originalFilename = avatar.getOriginalFilename();
                String extension = "";
                if (originalFilename != null && originalFilename.contains(".")) {
                    extension = originalFilename.substring(originalFilename.lastIndexOf("."));
                }
                String filename = userId + "_" + Instant.now().toEpochMilli() + extension;

                Path filePath = uploadPath.resolve(filename);
                Files.copy(avatar.getInputStream(), filePath);

                String relativeUrl = PROFILE_IMAGE_DIR + "/" + filename;
                user.setAvatarUrl(relativeUrl);
            } catch (IOException e) {
                throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR,
                    "Failed to upload avatar image");
            }
        }

        userRepository.save(user);
        return UserProfileResponse.fromEntity(user);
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

    @Override
    @Transactional
    public void changePassword(Long userId, ChangePasswordRequest request) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));

        if (!passwordEncoder.matches(request.getCurrentPassword(), user.getPassword())) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, CURRENT_PASSWORD_INCORRECT);
        }

        if (!request.getNewPassword().equals(request.getConfirmPassword())) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, PASSWORD_CONFIRM_MISMATCH);
        }

        user.setPassword(passwordEncoder.encode(request.getNewPassword()));
        userRepository.save(user);
    }
}
