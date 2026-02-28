package com.us.aivstep.controller;

import com.us.aivstep.constant.Message;
import com.us.aivstep.dto.vstep.AssembleVstepTestRequest;
import com.us.aivstep.dto.vstep.CreateListeningSectionRequest;
import com.us.aivstep.dto.vstep.CreateReadingSectionRequest;
import com.us.aivstep.dto.vstep.CreateSpeakingSectionRequest;
import com.us.aivstep.dto.vstep.CreateVstepSectionResponse;
import com.us.aivstep.dto.vstep.CreateWritingSectionRequest;
import com.us.aivstep.dto.vstep.UpdateListeningSectionRequest;
import com.us.aivstep.dto.vstep.UpdateReadingSectionRequest;
import com.us.aivstep.dto.vstep.UpdateSpeakingSectionRequest;
import com.us.aivstep.dto.vstep.UpdateWritingSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.dto.vstep.VstepSectionOverviewResponse;
import com.us.aivstep.dto.vstep.admin.AdminListeningSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminReadingSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminSpeakingSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminWritingSectionResponse;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.service.VstepSectionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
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
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

/**
 * REST Controller for VSTEP Section management.
 * Provides endpoints for creating, reading, updating, and deleting VSTEP sections.
 */
@RestController
@RequestMapping("/api/v1/vstep-sections")
@RequiredArgsConstructor
@Tag(name = "04. VSTEP Sections", description = "APIs for managing VSTEP sections (standalone or within tests)")
@SecurityRequirement(name = "BearerAuth")
public class VstepSectionController {
    
    private final VstepSectionService vstepSectionService;
    
    /**
     * Get a VSTEP Listening section with full details and correct answers for Admin.
     */
    @GetMapping("/listening/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Get a VSTEP Listening section (Admin)",
            description = "Retrieves a Listening section with all questions and correct answers. Admin only."
    )
    public ResponseEntity<Map<String, Object>> getListeningSectionAdmin(
            @Parameter(description = "Section ID") @PathVariable Long id
    ) {
        AdminListeningSectionResponse response = vstepSectionService.getListeningSectionAdmin(id);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get a VSTEP Reading section with full details and correct answers for Admin.
     */
    @GetMapping("/reading/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Get a VSTEP Reading section (Admin)",
            description = "Retrieves a Reading section with all questions and correct answers. Admin only."
    )
    public ResponseEntity<Map<String, Object>> getReadingSectionAdmin(
            @Parameter(description = "Section ID") @PathVariable Long id
    ) {
        AdminReadingSectionResponse response = vstepSectionService.getReadingSectionAdmin(id);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get a VSTEP Writing section with full details for Admin.
     */
    @GetMapping("/writing/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Get a VSTEP Writing section (Admin)",
            description = "Retrieves a Writing section with tasks and sample answers. Admin only."
    )
    public ResponseEntity<Map<String, Object>> getWritingSectionAdmin(
            @Parameter(description = "Section ID") @PathVariable Long id
    ) {
        AdminWritingSectionResponse response = vstepSectionService.getWritingSectionAdmin(id);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get a VSTEP Speaking section with full details for Admin.
     */
    @GetMapping("/speaking/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Get a VSTEP Speaking section (Admin)",
            description = "Retrieves a Speaking section with tasks, descriptions and sample answers. Admin only."
    )
    public ResponseEntity<Map<String, Object>> getSpeakingSectionAdmin(
            @Parameter(description = "Section ID") @PathVariable Long id
    ) {
        AdminSpeakingSectionResponse response = vstepSectionService.getSpeakingSectionAdmin(id);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Create a new VSTEP Listening section with full data.
     * Includes parts, transcripts, and multiple choice questions.
     * Audio files are uploaded as multipart form data.
     * Admin only endpoint.
     *
     * @param request the listening section creation request (JSON part)
     * @param audioFiles list of audio files for each part (one per part, in order)
     * @return response containing created section details
     */
    @PostMapping(value = "/listening", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create a new VSTEP Listening section with full data",
            description = "Creates a new Listening section with parts, transcripts, and MCQ questions. "
                    + "Send as multipart/form-data with 'data' (JSON) and 'audioFiles' (audio files for each part).",
            responses = {
                @ApiResponse(
                        responseCode = "201",
                        description = "Listening section created successfully",
                        content = @Content(schema = @Schema(implementation = CreateVstepSectionResponse.class))
                    ),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Test not found (if testId provided)")
            }
    )
    public ResponseEntity<Map<String, Object>> createListeningSection(
            @RequestPart("data") String requestJson,
            @RequestPart(value = "audioFiles", required = false) List<MultipartFile> audioFiles
    ) throws com.fasterxml.jackson.core.JsonProcessingException {
        com.fasterxml.jackson.databind.ObjectMapper objectMapper = new com.fasterxml.jackson.databind.ObjectMapper();
        CreateListeningSectionRequest request = objectMapper.readValue(requestJson, CreateListeningSectionRequest.class);
        
        CreateVstepSectionResponse response = vstepSectionService.createListeningSection(request, audioFiles);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", response.getMessage());
        body.put("data", response.getSection());
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Create a new VSTEP Reading section with full data.
     * Includes parts with passages and multiple choice questions.
     * Admin only endpoint.
     *
     * @param request the reading section creation request
     * @return response containing created section details
     */
    @PostMapping("/reading")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create a new VSTEP Reading section with full data",
            description = "Creates a new Reading section with parts (topic + passage) and MCQ questions. Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "201",
                        description = "Reading section created successfully",
                        content = @Content(schema = @Schema(implementation = CreateVstepSectionResponse.class))
                    ),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Test not found (if testId provided)")
            }
    )
    public ResponseEntity<Map<String, Object>> createReadingSection(
            @Valid @RequestBody CreateReadingSectionRequest request
    ) {
        CreateVstepSectionResponse response = vstepSectionService.createReadingSection(request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", response.getMessage());
        body.put("data", response.getSection());
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Create a new VSTEP Writing section with full data.
     * Includes parts with task descriptions and sample answers.
     * Admin only endpoint.
     *
     * @param request the writing section creation request
     * @return response containing created section details
     */
    @PostMapping("/writing")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create a new VSTEP Writing section with full data",
            description = "Creates a new Writing section with parts (task description + sample answer). Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "201",
                        description = "Writing section created successfully",
                        content = @Content(schema = @Schema(implementation = CreateVstepSectionResponse.class))
                    ),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Test not found (if testId provided)")
            }
    )
    public ResponseEntity<Map<String, Object>> createWritingSection(
            @Valid @RequestBody CreateWritingSectionRequest request
    ) {
        CreateVstepSectionResponse response = vstepSectionService.createWritingSection(request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", response.getMessage());
        body.put("data", response.getSection());
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Create a new VSTEP Speaking section with full data.
     * Includes parts with task descriptions, sample transcripts, and optional audio.
     * Admin only endpoint.
     *
     * @param request the speaking section creation request
     * @return response containing created section details
     */
    @PostMapping("/speaking")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Create a new VSTEP Speaking section with full data",
            description = "Creates a new Speaking section with parts (name + description + sample transcript). Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "201",
                        description = "Speaking section created successfully",
                        content = @Content(schema = @Schema(implementation = CreateVstepSectionResponse.class))
                    ),
                @ApiResponse(responseCode = "400", description = "Invalid request body"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Test not found (if testId provided)")
            }
    )
    public ResponseEntity<Map<String, Object>> createSpeakingSection(
            @Valid @RequestBody CreateSpeakingSectionRequest request
    ) {
        CreateVstepSectionResponse response = vstepSectionService.createSpeakingSection(request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", response.getMessage());
        body.put("data", response.getSection());
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Assemble a full VSTEP test from 4 existing standalone sections.
     * Links the Listening, Reading, Writing, and Speaking sections to a new test.
     * Admin only endpoint.
     *
     * @param request contains test name and section IDs
     * @return response containing assembled test details
     */
    @PostMapping("/assemble")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Assemble a full VSTEP test from 4 existing sections",
            description = "Creates a new test and links 4 standalone sections (L, R, W, S) to it. Admin only.",
            responses = {
                @ApiResponse(responseCode = "201", description = "Test assembled successfully"),
                @ApiResponse(responseCode = "400", description = "Invalid request or section already linked"),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "One or more sections not found")
            }
    )
    public ResponseEntity<Map<String, Object>> assembleFullTest(
            @Valid @RequestBody AssembleVstepTestRequest request
    ) {
        Map<String, Object> result = vstepSectionService.assembleFullTest(request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", "Full VSTEP test assembled successfully");
        body.put("data", result);
        
        return ResponseEntity.status(HttpStatus.CREATED).body(body);
    }
    
    /**
     * Get all VSTEP sections with optional filters.
     * Supports pagination and filtering by skill, test ID, and standalone status.
     *
     * @param skill optional skill filter (S, L, R, W)
     * @param testId optional test ID filter
     * @param standalone optional standalone filter
     * @param page page number (0-indexed)
     * @param size page size
     * @param sortBy sort field (default: id)
     * @param sortDir sort direction (asc/desc, default: asc)
     * @return paginated list of sections
     */
    @GetMapping
    @Operation(
            summary = "Get all VSTEP sections",
            description = "Retrieves a paginated list of VSTEP sections with optional filters",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Sections retrieved successfully",
                        content = @Content(schema = @Schema(implementation = VstepSectionListResponse.class))
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated")
            }
    )
    public ResponseEntity<Map<String, Object>> getAllVstepSections(
            @Parameter(description = "Filter by skill (S, L, R, W)")
            @RequestParam(required = false) EVstepSkill skill,
            
            @Parameter(description = "Filter by test ID")
            @RequestParam(name = "test_id", required = false) Long testId,
            
            @Parameter(description = "Filter by standalone status (true for standalone sections only)")
            @RequestParam(required = false) Boolean standalone,
            
            @Parameter(description = "Page number (0-indexed)")
            @RequestParam(defaultValue = "0") int page,
            
            @Parameter(description = "Page size")
            @RequestParam(defaultValue = "10") int size,
            
            @Parameter(description = "Sort by field")
            @RequestParam(name = "sort_by", defaultValue = "id") String sortBy,
            
            @Parameter(description = "Sort direction (asc/desc)")
            @RequestParam(name = "sort_dir", defaultValue = "asc") String sortDir
    ) {
        Sort.Direction direction = sortDir.equalsIgnoreCase("desc") 
                ? Sort.Direction.DESC 
                : Sort.Direction.ASC;
        Pageable pageable = PageRequest.of(page, size, Sort.by(direction, sortBy));
        
        // Get userId from authenticated user
        Long userId = com.us.aivstep.configs.AuthUtil.getCurrentUserId();
        
        VstepSectionListResponse response = vstepSectionService.getAllVstepSections(
                skill, testId, standalone, pageable, userId
        );
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_LIST_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Get a VSTEP section by ID.
     * Returns basic section info and user's attempt history.
     *
     * @param id section ID
     * @return section detail response with user histories
     */
    @GetMapping("/{id}")
    @Operation(
            summary = "Get a VSTEP section by ID",
            description = "Retrieves a single VSTEP section by its ID with basic info and user's attempt history.",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Section retrieved successfully",
                        content = @Content(schema = @Schema(implementation = VstepSectionOverviewResponse.class))
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> getVstepSectionById(
            @Parameter(description = "Section ID")
            @PathVariable Long id
    ) {
        // Get userId from authenticated user
        Long userId = com.us.aivstep.configs.AuthUtil.getCurrentUserId();
        
        VstepSectionDetailResponse response = vstepSectionService.getVstepSectionById(id, userId);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DETAIL_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Update an existing VSTEP Listening section with full data.
     */
    @PutMapping(value = "/listening/{id}", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update an existing VSTEP Listening section",
            description = "Updates a Listening section with parts, transcripts, and MCQ questions. "
                    + "Send as multipart/form-data with 'data' (JSON) and 'audioFiles' (audio files for new parts). Admin only."
    )
    public ResponseEntity<Map<String, Object>> updateListeningSection(
            @Parameter(description = "Section ID") @PathVariable Long id,
            @RequestPart("data") String requestJson,
            @RequestPart(value = "audioFiles", required = false) List<MultipartFile> audioFiles
    ) throws com.fasterxml.jackson.core.JsonProcessingException {
        com.fasterxml.jackson.databind.ObjectMapper objectMapper = new com.fasterxml.jackson.databind.ObjectMapper();
        UpdateListeningSectionRequest request = objectMapper.readValue(requestJson, UpdateListeningSectionRequest.class);
        
        VstepSectionDetailResponse response = vstepSectionService.updateListeningSection(id, request, audioFiles);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_UPDATE_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Update an existing VSTEP Reading section with full data.
     */
    @PutMapping("/reading/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update an existing VSTEP Reading section",
            description = "Updates a Reading section with parts and questions. Admin only."
    )
    public ResponseEntity<Map<String, Object>> updateReadingSection(
            @Parameter(description = "Section ID") @PathVariable Long id,
            @Valid @RequestBody UpdateReadingSectionRequest request
    ) {
        VstepSectionDetailResponse response = vstepSectionService.updateReadingSection(id, request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_UPDATE_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Update an existing VSTEP Writing section with full data.
     */
    @PutMapping("/writing/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update an existing VSTEP Writing section",
            description = "Updates a Writing section with topics and parts. Admin only."
    )
    public ResponseEntity<Map<String, Object>> updateWritingSection(
            @Parameter(description = "Section ID") @PathVariable Long id,
            @Valid @RequestBody UpdateWritingSectionRequest request
    ) {
        VstepSectionDetailResponse response = vstepSectionService.updateWritingSection(id, request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_UPDATE_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Update an existing VSTEP Speaking section with full data.
     */
    @PutMapping("/speaking/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Update an existing VSTEP Speaking section",
            description = "Updates a Speaking section with topics and parts. Admin only."
    )
    public ResponseEntity<Map<String, Object>> updateSpeakingSection(
            @Parameter(description = "Section ID") @PathVariable Long id,
            @Valid @RequestBody UpdateSpeakingSectionRequest request
    ) {
        VstepSectionDetailResponse response = vstepSectionService.updateSpeakingSection(id, request);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_UPDATE_SUCCESS);
        body.put("data", response);
        
        return ResponseEntity.ok(body);
    }
    
    /**
     * Delete a VSTEP section.
     * Admin only endpoint.
     *
     * @param id section ID
     * @return success message
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(
            summary = "Delete a VSTEP section",
            description = "Deletes a VSTEP section (soft delete). Admin only.",
            responses = {
                @ApiResponse(
                        responseCode = "200",
                        description = "Section deleted successfully"
                    ),
                @ApiResponse(responseCode = "401", description = "Not authenticated"),
                @ApiResponse(responseCode = "403", description = "Not authorized (requires ADMIN role)"),
                @ApiResponse(responseCode = "404", description = "Section not found")
            }
    )
    public ResponseEntity<Map<String, Object>> deleteVstepSection(
            @Parameter(description = "Section ID")
            @PathVariable Long id
    ) {
        vstepSectionService.deleteVstepSection(id);
        
        Map<String, Object> body = new HashMap<>();
        body.put("message", Message.SECTION_DELETE_SUCCESS);
        body.put("data", null);
        
        return ResponseEntity.ok(body);
    }
}
