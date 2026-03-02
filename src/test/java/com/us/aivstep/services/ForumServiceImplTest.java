package com.us.aivstep.services;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;
import static org.instancio.Select.field;

import com.us.aivstep.dto.forum.*;
import com.us.aivstep.entity.*;
import com.us.aivstep.enums.forum.*;
import com.us.aivstep.repository.*;
import com.us.aivstep.client.AiServiceClient;
import com.us.aivstep.config.AiServiceProperties;

import com.us.aivstep.service.impl.ForumServiceImpl;
import org.instancio.Instancio;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.*;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

import java.util.*;

class ForumServiceImplTest {

    @Mock
    private PostRepository postRepository;
    @Mock
    private UserRepository userRepository;
    @Mock
    private UserCommentRepository userCommentRepository;
    @Mock
    private UserPostInteractionRepository userPostInteractionRepository;
    @Mock
    private UserCommentInteractionRepository userCommentInteractionRepository;
    @Mock
    private TopicRepository topicRepository;
    @Mock
    private AiServiceClient aiServiceClient;
    @Mock
    private AiServiceProperties aiServiceProperties;

    @InjectMocks
    private ForumServiceImpl forumService;

    private User testUser;
    private Post testPost;
    private UserComment testComment;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);

        // 🔹 Generate test entities using Instancio
        testUser = Instancio.of(User.class)
            .set(field(User::getId), 1L)
            .set(field(User::getFullname), "testuser")
            .create();

        testPost = Instancio.of(Post.class)
            .set(field(Post::getId), 1L)
            .set(field(Post::getContent), "Hello World Post")
            .set(field(Post::getTopicId), 10L)
            .set(field(Post::getAuthorId), testUser.getId())
            .set(field(Post::getStatus), PostStatus.DRAFT)
            .set(field(Post::getSlug), "hello-world")
            .create();

        testComment = Instancio.of(UserComment.class)
            .set(field(UserComment::getId), 100L)
            .set(field(UserComment::getPostId), testPost.getId())
            .set(field(UserComment::getAuthorId), testUser.getId())
            .set(field(UserComment::getContent), "This is a comment")
            .set(field(UserComment::getStatus), CommentStatus.PUBLISHED)
            .create();
    }

    // ---------------------------------------------------------------------------------------------
    // TEST 1: createPost
    // ---------------------------------------------------------------------------------------------
    @Test
    @DisplayName("createPost - should create a new post successfully")
    void createPost_WhenValidRequest_ThenReturnPostResponse() {
        CreatePostRequest request = Instancio.of(CreatePostRequest.class)
            .set(field(CreatePostRequest::getContent), "My first post")
            .set(field(CreatePostRequest::getTopicId), 10L)
            .create();

        when(postRepository.existsBySlug(anyString())).thenReturn(false);
        when(postRepository.save(any(Post.class))).thenReturn(testPost);
        when(userRepository.findById(testUser.getId())).thenReturn(Optional.of(testUser));

        PostResponse response = forumService.createPost(request, testUser.getId());

        assertNotNull(response);
        assertEquals(testPost.getContent(), response.getContent());
        verify(postRepository).save(any(Post.class));
        verify(userRepository).findById(testUser.getId());
    }

    @Test
    @DisplayName("createPost - should throw exception when user not found")
    void createPost_WhenUserNotFound_ThenThrowException() {
        CreatePostRequest request = Instancio.of(CreatePostRequest.class)
            .set(field(CreatePostRequest::getContent), "Missing user post")
            .set(field(CreatePostRequest::getTopicId), 10L)
            .create();

        when(postRepository.existsBySlug(anyString())).thenReturn(false);
        when(userRepository.findById(anyLong())).thenReturn(Optional.empty());

        ResponseStatusException ex = assertThrows(
            ResponseStatusException.class,
            () -> forumService.createPost(request, 999L)
        );

        assertEquals(HttpStatus.NOT_FOUND, ex.getStatusCode());
        assertEquals("user.not.found", ex.getReason());
    }

    // ---------------------------------------------------------------------------------------------
    // TEST 2: createComment
    // ---------------------------------------------------------------------------------------------
    @Test
    @DisplayName("createComment - should create a new comment successfully")
    void createComment_WhenValidRequest_ThenReturnCommentResponse() {
        CreateCommentRequest request = Instancio.of(CreateCommentRequest.class)
            .set(field(CreateCommentRequest::getContent), "Nice post!")
            .set(field(CreateCommentRequest::getPostId), testPost.getId())
            .set(field(CreateCommentRequest::getParentCommentId), null)
            .create();

        when(postRepository.findById(testPost.getId())).thenReturn(Optional.of(testPost));
        when(userRepository.findById(testUser.getId())).thenReturn(Optional.of(testUser));
        when(userCommentRepository.save(any(UserComment.class))).thenReturn(testComment);
        when(postRepository.save(any(Post.class))).thenReturn(testPost);

        CommentResponse response = forumService.createComment(request, testUser.getId());

        assertNotNull(response);
        assertEquals("This is a comment", response.getContent());
        verify(userCommentRepository).save(any(UserComment.class));
        verify(postRepository).save(any(Post.class)); // once for comment count update
    }

    @Test
    @DisplayName("createComment - should throw exception when post not found")
    void createComment_WhenPostNotFound_ThenThrowException() {
        CreateCommentRequest request = Instancio.of(CreateCommentRequest.class)
            .set(field(CreateCommentRequest::getPostId), 999L)
            .create();

        when(postRepository.findById(999L)).thenReturn(Optional.empty());

        ResponseStatusException ex = assertThrows(
            ResponseStatusException.class,
            () -> forumService.createComment(request, testUser.getId())
        );

        assertEquals("post.not.found", ex.getReason());
    }

    // ---------------------------------------------------------------------------------------------
    // TEST 3: interactWithPost
    // ---------------------------------------------------------------------------------------------
    @Test
    @DisplayName("interactWithPost - should add a new like interaction")
    void interactWithPost_WhenNewLike_ThenCreatesInteraction() {
        InteractionRequest request = Instancio.of(InteractionRequest.class)
            .set(field(InteractionRequest::getType), InteractionType.LIKE)
            .create();

        when(postRepository.findById(testPost.getId())).thenReturn(Optional.of(testPost));
        when(userRepository.findById(testUser.getId())).thenReturn(Optional.of(testUser));
        when(userPostInteractionRepository.findByPostIdAndUserId(testPost.getId(), testUser.getId()))
            .thenReturn(Optional.empty());

        when(userPostInteractionRepository.countByPostIdAndType(anyLong(), any()))
            .thenReturn(1L);
        when(postRepository.findById(testPost.getId())).thenReturn(Optional.of(testPost));

        InteractionResponse response = forumService.interactWithPost(
            testPost.getId(), request, testUser.getId());

        assertNotNull(response);
        verify(userPostInteractionRepository).save(any(UserPostInteraction.class));
        verify(postRepository).updatePostCounts(anyLong(), anyInt(), anyInt());
    }

    @Test
    @DisplayName("interactWithPost - should remove like when same interaction repeated")
    void interactWithPost_WhenRepeatSameInteraction_ThenRemoveIt() {
        InteractionRequest request = Instancio.of(InteractionRequest.class)
            .set(field(InteractionRequest::getType), InteractionType.LIKE)
            .create();

        UserPostInteraction existing = UserPostInteraction.builder()
            .id(new UserPostInteractionKey(testPost.getId(), testUser.getId()))
            .type(InteractionType.LIKE)
            .post(testPost)
            .user(testUser)
            .build();

        when(postRepository.findById(testPost.getId())).thenReturn(Optional.of(testPost));
        when(userRepository.findById(testUser.getId())).thenReturn(Optional.of(testUser));
        when(userPostInteractionRepository.findByPostIdAndUserId(testPost.getId(), testUser.getId()))
            .thenReturn(Optional.of(existing));
        when(postRepository.findById(testPost.getId())).thenReturn(Optional.of(testPost));

        InteractionResponse response = forumService.interactWithPost(
            testPost.getId(), request, testUser.getId());

        assertNotNull(response);
        verify(userPostInteractionRepository).deleteByPostIdAndUserId(testPost.getId(), testUser.getId());
    }

    // ============================================================
    // 🧩 INTERACT WITH COMMENT
    // ============================================================
    @Test
    @DisplayName("interactWithComment - should add a like when new interaction")
    void interactWithComment_WhenNewLike_ThenCreateInteraction() {
        InteractionRequest request = Instancio.of(InteractionRequest.class)
            .set(field(InteractionRequest::getType), InteractionType.LIKE)
            .create();

        when(userCommentRepository.findById(testComment.getId())).thenReturn(Optional.of(testComment));
        when(userRepository.findById(testUser.getId())).thenReturn(Optional.of(testUser));
        when(userCommentInteractionRepository.findByCommentIdAndUserId(testComment.getId(), testUser.getId()))
            .thenReturn(Optional.empty());
        when(userCommentInteractionRepository.countByCommentIdAndType(anyLong(), any())).thenReturn(1L);
        when(userCommentRepository.findById(testComment.getId())).thenReturn(Optional.of(testComment));

        InteractionResponse response =
            forumService.interactWithComment(testComment.getId(), request, testUser.getId());

        assertNotNull(response);
        verify(userCommentInteractionRepository).save(any(UserCommentInteraction.class));
        verify(userCommentRepository).updateCommentCounts(anyLong(), anyInt(), anyInt());
    }

    @Test
    @DisplayName("interactWithComment - should remove like when same interaction repeated")
    void interactWithComment_WhenSameType_ThenRemove() {
        InteractionRequest request = Instancio.of(InteractionRequest.class)
            .set(field(InteractionRequest::getType), InteractionType.LIKE)
            .create();

        UserCommentInteraction existing = UserCommentInteraction.builder()
            .id(new UserCommentInteractionKey(testComment.getId(), testUser.getId()))
            .type(InteractionType.LIKE)
            .comment(testComment)
            .user(testUser)
            .build();

        when(userCommentRepository.findById(testComment.getId())).thenReturn(Optional.of(testComment));
        when(userRepository.findById(testUser.getId())).thenReturn(Optional.of(testUser));
        when(userCommentInteractionRepository.findByCommentIdAndUserId(testComment.getId(), testUser.getId()))
            .thenReturn(Optional.of(existing));
        when(userCommentRepository.findById(testComment.getId())).thenReturn(Optional.of(testComment));

        InteractionResponse response =
            forumService.interactWithComment(testComment.getId(), request, testUser.getId());

        assertNotNull(response);
        verify(userCommentInteractionRepository).deleteByCommentIdAndUserId(testComment.getId(), testUser.getId());
    }

    @Test
    @DisplayName("interactWithComment - should throw exception when comment not found")
    void interactWithComment_WhenCommentMissing_ThenThrowException() {
        InteractionRequest request = Instancio.of(InteractionRequest.class)
            .set(field(InteractionRequest::getType), InteractionType.LIKE)
            .create();

        when(userCommentRepository.findById(999L)).thenReturn(Optional.empty());

        ResponseStatusException ex = assertThrows(
            ResponseStatusException.class,
            () -> forumService.interactWithComment(999L, request, testUser.getId())
        );

        assertEquals(HttpStatus.NOT_FOUND, ex.getStatusCode());
        assertEquals("comment.not.found", ex.getReason());
    }

    // ============================================================
    // 🔍 FILTER POSTS
    // ============================================================
    @Test
    @DisplayName("filterPosts - should return filtered posts with pagination")
    void filterPosts_WhenValidCriteria_ThenReturnPagedResult() {
        PostFilterRequest request = Instancio.of(PostFilterRequest.class)
            .set(field(PostFilterRequest::getPage), 1)
            .set(field(PostFilterRequest::getSize), 5)
            .set(field(PostFilterRequest::getTopicId), 10L)
            .set(field(PostFilterRequest::getAuthorId), testUser.getId())
            .set(field(PostFilterRequest::getStartTime), System.currentTimeMillis() - 86400000L)
            .set(field(PostFilterRequest::getEndTime), System.currentTimeMillis())
            .create();

        List<Post> postList = List.of(testPost);
        Page<Post> postPage = new PageImpl<>(postList, PageRequest.of(0, 5), postList.size());

        when(postRepository.findPostsWithFilters(
            eq(request.getTopicId()),
            eq(request.getAuthorId()),
            any(Date.class),
            any(Date.class),
            any(Pageable.class)
        )).thenReturn(postPage);

        PostFilterResponse response = forumService.filterPosts(request, null);

        assertNotNull(response);
        assertEquals(1, response.getTotalPosts());
        assertEquals(1, response.getTotalPages());
        assertEquals(1, response.getCurrentPage());
        assertEquals(5, response.getPageSize());
        verify(postRepository).findPostsWithFilters(
            eq(10L),
            eq(testUser.getId()),
            any(Date.class),
            any(Date.class),
            any(Pageable.class)
        );
    }

    @Test
    @DisplayName("filterPosts - should handle null dates gracefully")
    void filterPosts_WhenNullDates_ThenUseDefaults() {
        PostFilterRequest request = Instancio.of(PostFilterRequest.class)
            .set(field(PostFilterRequest::getPage), 1)
            .set(field(PostFilterRequest::getSize), 10)
            .set(field(PostFilterRequest::getStartTime), null)
            .set(field(PostFilterRequest::getEndTime), null)
            .create();

        when(postRepository.findPostsWithFilters(any(), any(), any(), any(), any()))
            .thenReturn(new PageImpl<>(List.of()));

        PostFilterResponse response = forumService.filterPosts(request, null);

        assertNotNull(response);
        assertEquals(0, response.getTotalPosts());
        verify(postRepository).findPostsWithFilters(any(), any(), any(), any(), any());
    }
}

