package com.us.aivstep.controller;

import com.us.aivstep.configs.AuthUtil;
import com.us.aivstep.service.AudioStorageService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Controller for serving private audio files.
 */
@RestController
@RequestMapping("/api/audio")
@RequiredArgsConstructor
@Slf4j
@Tag(name = "Audio", description = "APIs for accessing private audio files")
public class AudioController {
    
    private final AudioStorageService audioStorageService;
    
    /**
     * Get private speaking audio file.
     * Only the user who owns the audio can access it.
     * 
     * Path format: /api/audio/speaking/{userId}/{sectionHistoryId}/{filename}
     */
    @GetMapping("/speaking/{userId}/{sectionHistoryId}/{filename}")
    @Operation(
        summary = "Get speaking audio file",
        description = "Retrieves a private speaking audio file. Only accessible by the owner."
    )
    public ResponseEntity<Resource> getSpeakingAudio(
            @Parameter(description = "User ID") @PathVariable Long userId,
            @Parameter(description = "Section History ID") @PathVariable Long sectionHistoryId,
            @Parameter(description = "Filename") @PathVariable String filename) {
        
        try {
            // Get current user ID from authenticated user
            Long currentUserId = AuthUtil.getCurrentUserId();
            
            // Construct relative path
            String relativePath = String.format("private/speaking/%d/%d/%s", 
                userId, sectionHistoryId, filename);
            
            // Check access permission
            if (!audioStorageService.hasAccess(currentUserId, relativePath)) {
                log.warn("Unauthorized access attempt to audio file: {} by user: {}", 
                    relativePath, currentUserId);
                return ResponseEntity.status(HttpStatus.FORBIDDEN).build();
            }
            
            // Get file
            String absolutePath = audioStorageService.getAbsoluteFilePath(relativePath);
            Path filePath = Paths.get(absolutePath);
            
            if (!Files.exists(filePath)) {
                log.error("Audio file not found: {}", relativePath);
                return ResponseEntity.notFound().build();
            }
            
            Resource resource = new FileSystemResource(filePath);
            
            // Determine content type from file extension
            String contentType = determineContentType(filename);
            
            return ResponseEntity.ok()
                .contentType(MediaType.parseMediaType(contentType))
                .header(HttpHeaders.CONTENT_DISPOSITION, 
                    "inline; filename=\"" + filename + "\"")
                .body(resource);
                
        } catch (Exception e) {
            log.error("Error serving audio file", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * Determine content type from filename extension.
     */
    private String determineContentType(String filename) {
        String lowerFilename = filename.toLowerCase();
        
        if (lowerFilename.endsWith(".mp3")) {
            return "audio/mpeg";
        } else if (lowerFilename.endsWith(".wav")) {
            return "audio/wav";
        } else if (lowerFilename.endsWith(".webm")) {
            return "audio/webm";
        } else if (lowerFilename.endsWith(".ogg")) {
            return "audio/ogg";
        } else if (lowerFilename.endsWith(".m4a")) {
            return "audio/mp4";
        }
        
        return "application/octet-stream";
    }
}
