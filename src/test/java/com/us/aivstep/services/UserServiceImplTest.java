package com.us.aivstep.services;

import static com.us.aivstep.constant.Message.USER_NOT_FOUND;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

import com.us.aivstep.dto.user.UserListResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.enums.user.EStatus;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.impl.UserServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

import java.time.Instant;
import java.util.Arrays;
import java.util.Date;
import java.util.Optional;

class UserServiceImplTest {

    @Mock
    private UserRepository userRepository;

    @InjectMocks
    private UserServiceImpl userService;

    private User testUser;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
        testUser = User.builder()
            .username("testuser")
            .email("test@example.com")
            .phone("0123456789")
            .role(ERole.USER)
            .status(EStatus.ACTIVE)
            .avatarUrl("https://example.com/avatar.jpg")
            .streak(0)
            .createdAt(new Date())
            .updatedAt(new Date())
            .lastLogin(Instant.now())
            .build();
        testUser.setId(1L);
    }

    @Test
    @DisplayName("updateUserAvatar - Should update avatar successfully")
    void testUpdateUserAvatar_Success_ThenSuccess() {
        // Given
        Long userId = 1L;
        String newAvatarUrl = "https://example.com/new-avatar.jpg";
        when(userRepository.findById(userId)).thenReturn(Optional.of(testUser));
        when(userRepository.save(any(User.class))).thenReturn(testUser);

        // When
        userService.updateUserAvatar(userId, newAvatarUrl);

        // Then
        verify(userRepository, times(1)).findById(userId);
        verify(userRepository, times(1)).save(testUser);
        assertEquals(newAvatarUrl, testUser.getAvatarUrl());
    }

    @Test
    @DisplayName("updateUserAvatar - Should throw exception when user not found")
    void testUpdateUserAvatar_UserNotFound_ThenThrowException() {
        // Given
        Long userId = 999L;
        String newAvatarUrl = "https://example.com/new-avatar.jpg";
        when(userRepository.findById(userId)).thenReturn(Optional.empty());

        // When & Then
        ResponseStatusException exception = assertThrows(
            ResponseStatusException.class,
            () -> userService.updateUserAvatar(userId, newAvatarUrl)
        );

        assertEquals(HttpStatus.NOT_FOUND, exception.getStatusCode());
        assertEquals(USER_NOT_FOUND, exception.getReason());
        verify(userRepository, times(1)).findById(userId);
        verify(userRepository, never()).save(any(User.class));
    }

    @Test
    @DisplayName("getProfile - Should return user profile when user exists")
    void testGetProfile_Success_ThenReturnUserProfileResponse() {
        // Given
        Long userId = 1L;
        when(userRepository.findById(userId)).thenReturn(Optional.of(testUser));

        // When
        UserProfileResponse response = userService.getProfile(userId);

        // Then
        assertNotNull(response);
        assertEquals(testUser.getId(), response.getId());
        assertEquals(testUser.getUsername(), response.getUsername());
        assertEquals(testUser.getEmail(), response.getEmail());
        assertEquals(testUser.getPhone(), response.getPhone());
        assertEquals(testUser.getStreak(), response.getStreak());
        assertEquals(testUser.getRole().toString(), response.getRole());
        assertEquals(testUser.getAvatarUrl(), response.getAvatarUrl());
        verify(userRepository, times(1)).findById(userId);
    }

    @Test
    @DisplayName("getProfile - Should throw exception when user not found")
    void testGetProfile_UserNotFound_ThenThrowException() {
        // Given
        Long userId = 999L;
        when(userRepository.findById(userId)).thenReturn(Optional.empty());

        // When & Then
        ResponseStatusException exception = assertThrows(
            ResponseStatusException.class,
            () -> userService.getProfile(userId)
        );

        assertEquals(HttpStatus.NOT_FOUND, exception.getStatusCode());
        assertEquals(USER_NOT_FOUND, exception.getReason());
        verify(userRepository, times(1)).findById(userId);
    }

    @Test
    @DisplayName("getAllUsers - Should return paginated user list successfully")
    void testGetAllUsers_Success_ThenReturnListOfUserResponse() {
        // Given
        Pageable pageable = PageRequest.of(0, 10);
        Page<User> userPage = new PageImpl<>(Arrays.asList(testUser), pageable, 1);
        when(userRepository.findAll(pageable)).thenReturn(userPage);

        // When
        UserListResponse response = userService.getAllUsers(pageable);

        // Then
        assertNotNull(response);
        assertNotNull(response.getUsers());
        assertEquals(1, response.getUsers().size());
        assertEquals(1, response.getTotalElements());
        assertEquals(1, response.getTotalPages());
        assertEquals(1, response.getCurrentPage());
        assertEquals(10, response.getPageSize());
        verify(userRepository, times(1)).findAll(pageable);
    }

    @Test
    @DisplayName("getAllUsers - Should return empty list when no users exist")
    void testGetAllUsers_EmptyList_ThenReturnEmptyList() {
        // Given
        Pageable pageable = PageRequest.of(0, 10);
        Page<User> emptyPage = new PageImpl<>(Arrays.asList(), pageable, 0);
        when(userRepository.findAll(pageable)).thenReturn(emptyPage);

        // When
        UserListResponse response = userService.getAllUsers(pageable);

        // Then
        assertNotNull(response);
        assertNotNull(response.getUsers());
        assertEquals(0, response.getUsers().size());
        assertEquals(0, response.getTotalElements());
        assertEquals(0, response.getTotalPages());
        assertEquals(1, response.getCurrentPage());
        assertEquals(10, response.getPageSize());
        verify(userRepository, times(1)).findAll(pageable);
    }
}
