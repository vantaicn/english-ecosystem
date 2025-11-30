package com.us.aivstep.services;

import static com.us.aivstep.constant.Message.USER_NOT_FOUND;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;
import static org.instancio.Select.field;

import com.us.aivstep.dto.user.UserListResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.enums.user.EStatus;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.impl.UserServiceImpl;
import org.instancio.Instancio;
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

import java.util.List;
import java.util.Optional;

class UserServiceImplTest {

    @Mock
    private UserRepository userRepository;

    @InjectMocks
    private UserServiceImpl userService;

    private User testUser;

    @BeforeEach
    void init() {
        MockitoAnnotations.openMocks(this);

        testUser = Instancio.of(User.class)
            .set(field(User::getId), 1L)
            .set(field(User::getFullname), "testuser")
            .set(field(User::getEmail), "test@example.com")
            .set(field(User::getPhone), "0123456789")
            .set(field(User::getAvatarUrl), "https://example.com/avatar.jpg")
            .set(field(User::getRole), ERole.USER)
            .set(field(User::getStatus), EStatus.ACTIVE)
            .create();
    }

    @Test
    @DisplayName("getProfile - Should return user profile when user exists")
    void getProfile_WhenUserExists_ThenReturnUserProfileResponse() {
        // Given
        Long userId = 1L;
        when(userRepository.findById(userId)).thenReturn(Optional.of(testUser));

        // When
        UserProfileResponse response = userService.getProfile(userId);

        // Then
        assertNotNull(response);
        assertEquals(testUser.getId(), response.getId());
        assertEquals(testUser.getFullname(), response.getFullname());
        assertEquals(testUser.getEmail(), response.getEmail());
        assertEquals(testUser.getPhone(), response.getPhone());
        assertEquals(testUser.getRole().toString(), response.getRole());
        assertEquals(testUser.getAvatarUrl(), response.getAvatarUrl());
        verify(userRepository, times(1)).findById(userId);
    }

    @Test
    @DisplayName("getProfile - Should throw exception when user not found")
    void getProfile_WhenUserNotFound_ThenThrowException() {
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
    void getAllUsers_WhenUsersExist_ThenReturnUserListResponse() {
        // Given
        Pageable pageable = PageRequest.of(0, 10);

        List<User> userList = Instancio.ofList(User.class)
            .size(3)
            .set(field(User::getRole), ERole.USER)
            .set(field(User::getStatus), EStatus.ACTIVE)
            .create();

        Page<User> userPage = new PageImpl<>(userList, pageable, userList.size());
        when(userRepository.findAll(pageable)).thenReturn(userPage);

        // When
        UserListResponse response = userService.getAllUsers(pageable);

        // Then
        assertNotNull(response);
        assertEquals(3, response.getUsers().size());
        assertEquals(3, response.getTotalElements());
        assertEquals(1, response.getTotalPages());
        assertEquals(1, response.getCurrentPage());
        assertEquals(10, response.getPageSize());
        verify(userRepository, times(1)).findAll(pageable);
    }

    @Test
    @DisplayName("getAllUsers - Should return empty list when no users exist")
    void getAllUsers_WhenNoUsersExist_ThenReturnEmptyResponse() {
        // Given
        Pageable pageable = PageRequest.of(0, 10);
        Page<User> emptyPage = new PageImpl<>(List.of(), pageable, 0);
        when(userRepository.findAll(pageable)).thenReturn(emptyPage);

        // When
        UserListResponse response = userService.getAllUsers(pageable);

        // Then
        assertNotNull(response);
        assertEquals(0, response.getUsers().size());
        assertEquals(0, response.getTotalElements());
        assertEquals(0, response.getTotalPages());
        assertEquals(1, response.getCurrentPage());
        assertEquals(10, response.getPageSize());
        verify(userRepository, times(1)).findAll(pageable);
    }
}
