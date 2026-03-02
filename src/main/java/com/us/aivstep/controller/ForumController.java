package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.COMMENT_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.COMMENT_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.COMMENT_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.COMMENT_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.COMMENT_STATUS_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.COMMENT_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.INTERACTION_REMOVED;
import static com.us.aivstep.constant.Message.INTERACTION_SUCCESS;
import static com.us.aivstep.constant.Message.POST_CREATE_SUCCESS;
import static com.us.aivstep.constant.Message.POST_DELETE_SUCCESS;
import static com.us.aivstep.constant.Message.POST_DETAIL_SUCCESS;
import static com.us.aivstep.constant.Message.POST_FILTER_SUCCESS;
import static com.us.aivstep.constant.Message.POST_STATUS_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.POST_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.TOPIC_LIST_SUCCESS;
import static com.us.aivstep.constant.Message.AI_MODERATION_SUCCESS;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.dto.forum.CommentListResponse;
import com.us.aivstep.dto.forum.CommentResponse;
import com.us.aivstep.dto.forum.CreateCommentRequest;
import com.us.aivstep.dto.forum.CreatePostRequest;
import com.us.aivstep.dto.forum.InteractionRequest;
import com.us.aivstep.dto.forum.InteractionResponse;
import com.us.aivstep.dto.forum.PostDetailResponse;
import com.us.aivstep.dto.forum.PostFilterRequest;
import com.us.aivstep.dto.forum.PostFilterResponse;
import com.us.aivstep.dto.forum.PostResponse;
import com.us.aivstep.dto.forum.TopicListResponse;
import com.us.aivstep.dto.forum.UpdateCommentRequest;
import com.us.aivstep.dto.forum.UpdateCommentStatusRequest;
import com.us.aivstep.dto.forum.UpdatePostRequest;
import com.us.aivstep.dto.forum.UpdatePostStatusRequest;
import com.us.aivstep.service.ForumService;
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
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

/**
 * Controller for forum operations.
 */
@RestController
@RequestMapping("/api/v1/forum")
@Tag(name = "18. Forum", description = "APIs for forum post management")
public class ForumController {

    private final ForumService forumService;

    public ForumController(ForumService forumService) {
        this.forumService = forumService;
    }

    /**
     * Creates a new post.
     */
    @Operation(summary = "Create a new post",
        description = "Creates a new forum post with the provided content and topic")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Post created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PostResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "401", description = "User not authenticated",
            content = @Content)
    })
    @PostMapping("/posts")
    public ResponseEntity<?> createPost(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Post creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreatePostRequest.class))
        )
        @Valid @RequestBody CreatePostRequest request) {

        Map<String, Object> response = new HashMap<>();
        Long authorId = AuthUtil.getCurrentUserId();
        Map<String, Object> createResult = forumService.createPost(request, authorId);

        response.put("message", POST_CREATE_SUCCESS);
        response.put("data", createResult);
        return ResponseEntity.ok(response);
    }

    /**
     * Retrieves post details by ID.
     */
    @Operation(summary = "Get post details",
        description = "Retrieves detailed information about a post including comments")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Post details retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PostDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Post not found",
            content = @Content)
    })
    @GetMapping("/posts/{postId}")
    public ResponseEntity<?> getPostDetail(
        @Parameter(description = "Post ID", required = true)
        @PathVariable Long postId) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserIdOrNull();
        PostDetailResponse postDetail = forumService.getPostDetail(postId, userId);

        response.put("message", POST_DETAIL_SUCCESS);
        response.put("data", postDetail);
        return ResponseEntity.ok(response);
    }

    /**
     * Retrieves post by slug.
     */
    @Operation(summary = "Get post by slug",
        description = "Retrieves detailed information about a post using its slug")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Post details retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PostDetailResponse.class))),
        @ApiResponse(responseCode = "404", description = "Post not found",
            content = @Content)
    })
    @GetMapping("/posts/slug/{slug}")
    public ResponseEntity<?> getPostBySlug(
        @Parameter(description = "Post slug", required = true)
        @PathVariable String slug) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserIdOrNull();
        PostDetailResponse postDetail = forumService.getPostBySlug(slug, userId);

        response.put("message", POST_DETAIL_SUCCESS);
        response.put("data", postDetail);
        return ResponseEntity.ok(response);
    }

    /**
     * Edit post. Only the author can update (title, content, topic_id, optional slug).
     */
    @Operation(summary = "Update my post",
        description = "Updates the post (title, content, topic_id, optional slug). Only the author can update.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Post updated successfully",
            content = @Content(mediaType = "application/json", schema = @Schema(implementation = PostResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - not the author", content = @Content),
        @ApiResponse(responseCode = "404", description = "Post not found", content = @Content)
    })
    @PutMapping("/posts/{postId}")
    public ResponseEntity<?> updatePost(
        @Parameter(description = "Post ID", required = true) @PathVariable Long postId,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Post update details",
            required = true,
            content = @Content(mediaType = "application/json", schema = @Schema(implementation = UpdatePostRequest.class)))
        @Valid @RequestBody UpdatePostRequest request) {
        Long userId = AuthUtil.getCurrentUserId();
        Map<String, Object> response = new HashMap<>();
        PostResponse data = forumService.updatePost(postId, request, userId);
        response.put("message", POST_UPDATE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * User soft-deletes own post (PUBLISHED or DRAFT -> DELETED). Only the author can do this.
     */
    @Operation(summary = "Delete my post",
        description = "Soft-deletes the post (sets status to DELETED). Only the author can delete; only PUBLISHED or DRAFT posts can be deleted.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Post deleted successfully",
            content = @Content(mediaType = "application/json", schema = @Schema(implementation = PostResponse.class))),
        @ApiResponse(responseCode = "400", description = "Post cannot be deleted (e.g. already DELETED/REJECTED)", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - not the author", content = @Content),
        @ApiResponse(responseCode = "404", description = "Post not found", content = @Content)
    })
    @DeleteMapping("/posts/{postId}")
    public ResponseEntity<?> deleteMyPost(
        @Parameter(description = "Post ID", required = true) @PathVariable Long postId) {
        Long userId = AuthUtil.getCurrentUserId();
        Map<String, Object> response = new HashMap<>();
        PostResponse data = forumService.deleteMyPost(postId, userId);
        response.put("message", POST_DELETE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Get all posts of the current user (all statuses), paginated.
     */
    @Operation(summary = "Get my posts",
        description = "Returns paginated list of posts by the current user (all statuses)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Posts retrieved", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content)
    })
    @GetMapping("/posts/mine")
    public ResponseEntity<?> getMyPosts(
        @Parameter(description = "Page number (1-based)", example = "1") @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10") @RequestParam(defaultValue = "10") Integer size) {
        Long userId = AuthUtil.getCurrentUserId();
        Map<String, Object> response = new HashMap<>();
        PostFilterResponse data = forumService.getMyPosts(userId, page, size);
        response.put("message", POST_FILTER_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Admin: get all posts (all statuses), paginated.
     */
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Admin: get all posts",
        description = "Returns paginated list of all forum posts (all statuses). Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Posts retrieved", content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin only", content = @Content)
    })
    @GetMapping("/admin/posts")
    public ResponseEntity<?> getAdminPosts(
        @Parameter(description = "Page number (1-based)", example = "1") @RequestParam(defaultValue = "1") Integer page,
        @Parameter(description = "Page size", example = "10") @RequestParam(defaultValue = "10") Integer size) {
        Map<String, Object> response = new HashMap<>();
        PostFilterResponse data = forumService.getAdminPosts(page, size);
        response.put("message", POST_FILTER_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Creates a new comment.
     */
    @Operation(summary = "Create a new comment",
        description = "Creates a new comment on a post or replies to an existing comment")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Comment created successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CommentResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "401", description = "User not authenticated",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Post or parent comment not found",
            content = @Content)
    })
    @PostMapping("/comments")
    public ResponseEntity<?> createComment(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Comment creation details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CreateCommentRequest.class))
        )
        @Valid @RequestBody CreateCommentRequest request) {

        Map<String, Object> response = new HashMap<>();
        Long authorId = AuthUtil.getCurrentUserId();
        CommentResponse commentResponse = forumService.createComment(request, authorId);

        response.put("message", COMMENT_CREATE_SUCCESS);
        response.put("data", commentResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates a comment.
     */
    @Operation(summary = "Update a comment",
        description = "Updates the content of an existing comment (only by the author)")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Comment updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CommentResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "401", description = "User not authenticated",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Comment not found or access denied",
            content = @Content)
    })
    @PutMapping("/comments/{commentId}")
    public ResponseEntity<?> updateComment(
        @Parameter(description = "Comment ID", required = true)
        @PathVariable Long commentId,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Comment update details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdateCommentRequest.class))
        )
        @Valid @RequestBody UpdateCommentRequest request) {

        Map<String, Object> response = new HashMap<>();
        Long authorId = AuthUtil.getCurrentUserId();
        CommentResponse commentResponse = forumService.updateComment(commentId, request, authorId);

        response.put("message", COMMENT_UPDATE_SUCCESS);
        response.put("data", commentResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Retrieves comments for a post.
     */
    @Operation(summary = "Get comments for a post",
        description = "Retrieves all comments for a specific post with replies")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Comments retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CommentListResponse.class))),
        @ApiResponse(responseCode = "404", description = "Post not found",
            content = @Content)
    })
    @GetMapping("/posts/{postId}/comments")
    public ResponseEntity<?> getCommentsByPostId(
        @Parameter(description = "Post ID", required = true)
        @PathVariable Long postId) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserIdOrNull();
        CommentListResponse commentList = forumService.getCommentsByPostId(postId, userId);

        response.put("message", COMMENT_LIST_SUCCESS);
        response.put("data", commentList);
        return ResponseEntity.ok(response);
    }

    /**
     * Retrieves a specific comment with replies.
     */
    @Operation(summary = "Get comment details",
        description = "Retrieves detailed information about a specific comment with its replies")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Comment details retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CommentResponse.class))),
        @ApiResponse(responseCode = "404", description = "Comment not found",
            content = @Content)
    })
    @GetMapping("/comments/{commentId}")
    public ResponseEntity<?> getCommentById(
        @Parameter(description = "Comment ID", required = true)
        @PathVariable Long commentId) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserIdOrNull();
        CommentResponse commentResponse = forumService.getCommentById(commentId, userId);

        response.put("message", COMMENT_DETAIL_SUCCESS);
        response.put("data", commentResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * User soft-deletes own comment (sets status to DELETED). Only the author can do this.
     */
    @Operation(summary = "Delete my comment",
        description = "Soft-deletes the comment (sets status to DELETED). Only the author can delete.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Comment deleted successfully",
            content = @Content(mediaType = "application/json", schema = @Schema(implementation = CommentResponse.class))),
        @ApiResponse(responseCode = "401", description = "Unauthorized", content = @Content),
        @ApiResponse(responseCode = "404", description = "Comment not found or not the author", content = @Content)
    })
    @DeleteMapping("/comments/{commentId}")
    public ResponseEntity<?> deleteMyComment(
        @Parameter(description = "Comment ID", required = true) @PathVariable Long commentId) {
        Long userId = AuthUtil.getCurrentUserId();
        Map<String, Object> response = new HashMap<>();
        CommentResponse data = forumService.deleteMyComment(commentId, userId);
        response.put("message", COMMENT_DELETE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Likes or dislikes a post.
     */
    @Operation(summary = "Interact with a post",
        description = "Likes or dislikes a post. If user already interacted with same type, "
            + "removes interaction. If different type, updates interaction.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Interaction successful",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = InteractionResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "401", description = "User not authenticated",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Post not found",
            content = @Content)
    })
    @PostMapping("/posts/{postId}/interact")
    public ResponseEntity<?> interactWithPost(
        @Parameter(description = "Post ID", required = true)
        @PathVariable Long postId,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Interaction details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = InteractionRequest.class))
        )
        @Valid @RequestBody InteractionRequest request) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserId();
        InteractionResponse interactionResponse = forumService.interactWithPost(postId, request, userId);

        response.put("message", INTERACTION_SUCCESS);
        response.put("data", interactionResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Likes or dislikes a comment.
     */
    @Operation(summary = "Interact with a comment",
        description = "Likes or dislikes a comment. If user already interacted with same type, "
            + "removes interaction. If different type, updates interaction.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Interaction successful",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = InteractionResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "401", description = "User not authenticated",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Comment not found",
            content = @Content)
    })
    @PostMapping("/comments/{commentId}/interact")
    public ResponseEntity<?> interactWithComment(
        @Parameter(description = "Comment ID", required = true)
        @PathVariable Long commentId,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Interaction details",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = InteractionRequest.class))
        )
        @Valid @RequestBody InteractionRequest request) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserId();
        InteractionResponse interactionResponse = forumService.interactWithComment(commentId, request, userId);

        response.put("message", INTERACTION_SUCCESS);
        response.put("data", interactionResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Removes interaction from a post.
     */
    @Operation(summary = "Remove post interaction",
        description = "Removes user's interaction (like/dislike) from a post")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Interaction removed successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = InteractionResponse.class))),
        @ApiResponse(responseCode = "401", description = "User not authenticated",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Post not found",
            content = @Content)
    })
    @DeleteMapping("/posts/{postId}/interact")
    public ResponseEntity<?> removePostInteraction(
        @Parameter(description = "Post ID", required = true)
        @PathVariable Long postId) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserId();
        InteractionResponse interactionResponse = forumService.removePostInteraction(postId, userId);

        response.put("message", INTERACTION_REMOVED);
        response.put("data", interactionResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Removes interaction from a comment.
     */
    @Operation(summary = "Remove comment interaction",
        description = "Removes user's interaction (like/dislike) from a comment")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Interaction removed successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = InteractionResponse.class))),
        @ApiResponse(responseCode = "401", description = "User not authenticated",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Comment not found",
            content = @Content)
    })
    @DeleteMapping("/comments/{commentId}/interact")
    public ResponseEntity<?> removeCommentInteraction(
        @Parameter(description = "Comment ID", required = true)
        @PathVariable Long commentId) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserId();
        InteractionResponse interactionResponse = forumService.removeCommentInteraction(commentId, userId);

        response.put("message", INTERACTION_REMOVED);
        response.put("data", interactionResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Retrieves all topics with type POST.
     */
    @Operation(summary = "Get post topics",
        description = "Retrieves all topics that have type POST")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Topics retrieved successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = TopicListResponse.class))),
        @ApiResponse(responseCode = "500", description = "Internal server error",
            content = @Content)
    })
    @GetMapping("/posts/topics")
    public ResponseEntity<?> getPostTopics() {

        Map<String, Object> response = new HashMap<>();
        TopicListResponse topicList = forumService.getPostTopics();

        response.put("message", TOPIC_LIST_SUCCESS);
        response.put("data", topicList);
        return ResponseEntity.ok(response);
    }

    /**
     * Filters posts by various criteria.
     */
    @Operation(summary = "Filter posts",
        description = "Filters posts by topic ID, author ID, and/or date range")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Posts filtered successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PostFilterResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request data",
            content = @Content),
        @ApiResponse(responseCode = "500", description = "Internal server error",
            content = @Content)
    })
    @PostMapping("/posts/filter")
    public ResponseEntity<?> filterPosts(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Post filter criteria",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PostFilterRequest.class))
        )
        @Valid @RequestBody PostFilterRequest request) {

        Map<String, Object> response = new HashMap<>();
        Long userId = AuthUtil.getCurrentUserIdOrNull();
        PostFilterResponse filterResponse = forumService.filterPosts(request, userId);

        response.put("message", POST_FILTER_SUCCESS);
        response.put("data", filterResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates post status (Admin only).
     */
    @Operation(summary = "Update post status",
        description = "Updates the status of a post by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Post status updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = PostResponse.class))),
        @ApiResponse(responseCode = "404", description = "Post not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/posts/{postId}/status")
    public ResponseEntity<?> updatePostStatus(
        @Parameter(description = "Post ID", required = true, example = "1")
        @PathVariable Long postId,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Post status update request",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdatePostStatusRequest.class))
        )
        @Valid @RequestBody UpdatePostStatusRequest request) {

        Map<String, Object> response = new HashMap<>();
        PostResponse postResponse = forumService.updatePostStatus(postId, request.getStatus());

        response.put("message", POST_STATUS_UPDATE_SUCCESS);
        response.put("data", postResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates comment status (Admin only).
     */
    @Operation(summary = "Update comment status",
        description = "Updates the status of a comment by ID. Admin only.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Comment status updated successfully",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = CommentResponse.class))),
        @ApiResponse(responseCode = "404", description = "Comment not found",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/comments/{commentId}/status")
    public ResponseEntity<?> updateCommentStatus(
        @Parameter(description = "Comment ID", required = true, example = "1")
        @PathVariable Long commentId,
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Comment status update request",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = UpdateCommentStatusRequest.class))
        )
        @Valid @RequestBody UpdateCommentStatusRequest request) {

        Map<String, Object> response = new HashMap<>();
        CommentResponse commentResponse = forumService.updateCommentStatus(commentId, request.getStatus());

        response.put("message", COMMENT_STATUS_UPDATE_SUCCESS);
        response.put("data", commentResponse);
        return ResponseEntity.ok(response);
    }

    /**
     * Request AI moderation for a post.
     * User presses "Request AI Review" button → calls this API.
     * AI evaluates post against 12 criteria (5 mandatory + 7 optional).
     * - Pass all mandatory + >=80% total → auto PUBLISHED
     * - Mandatory violation → auto REJECTED
     * - No mandatory violation but <80% → stays DRAFT for admin review
     */
    @Operation(summary = "Request AI moderation for a post",
        description = "Submits a DRAFT post for AI content moderation. "
            + "The AI evaluates the post against 12 criteria (5 mandatory + 7 optional). "
            + "Auto-approved if no mandatory violations and >=80% criteria passed. "
            + "Auto-rejected if mandatory criteria violated. "
            + "Otherwise stays as DRAFT for admin manual review.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "AI moderation completed",
            content = @Content(mediaType = "application/json")),
        @ApiResponse(responseCode = "400", description = "Post is not in DRAFT status",
            content = @Content),
        @ApiResponse(responseCode = "401", description = "Unauthorized",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - not the author",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Post not found",
            content = @Content)
    })
    @PostMapping("/posts/{postId}/ai-moderate")
    public ResponseEntity<?> requestAiModeration(
        @Parameter(description = "Post ID", required = true, example = "1")
        @PathVariable Long postId) {

        Long userId = AuthUtil.getCurrentUserId();
        Map<String, Object> result = forumService.requestAiModeration(postId, userId);

        Map<String, Object> response = new HashMap<>();
        response.put("message", AI_MODERATION_SUCCESS);
        response.put("data", result);
        return ResponseEntity.ok(response);
    }
}
