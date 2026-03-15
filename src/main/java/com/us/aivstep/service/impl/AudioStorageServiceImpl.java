package com.us.aivstep.service.impl;

import com.us.aivstep.service.AudioStorageService;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.Instant;
import java.util.Base64;
import java.util.Locale;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

/**
 * Implementation of AudioStorageService.
 * Stores audio files in a structured directory format:
 * uploads/private/speaking/{userId}/{sectionHistoryId}/{partId}_{timestamp}.{ext}
 */
@Service
@Slf4j
public class AudioStorageServiceImpl implements AudioStorageService {
    
    @Value("${file.upload-dir:uploads}")
    private String uploadDir;
    
    private static final String PRIVATE_SPEAKING_DIR = "private/speaking";
    
    @Override
    public String storeAudioFile(Long userId, Long sectionHistoryId, Long partId, 
                                 String audioBase64, String mimeType) throws IOException {
        
        // Remove data URI prefix if present (e.g., "data:audio/mp3;base64,")
        String base64Data = audioBase64;
        if (audioBase64.contains(",")) {
            base64Data = audioBase64.substring(audioBase64.indexOf(",") + 1);
        }
        
        // Decode base64 to bytes
        byte[] audioBytes;
        try {
            audioBytes = Base64.getDecoder().decode(base64Data);
        } catch (IllegalArgumentException e) {
            log.error("Failed to decode base64 audio data", e);
            throw new IOException("Invalid base64 audio data", e);
        }
        
        // Determine file extension from MIME type
        String extension = getExtensionFromMimeType(mimeType);
        
        // Create relative path: private/speaking/{userId}/{sectionHistoryId}/{partId}_{timestamp}.{ext}
        String timestamp = String.valueOf(Instant.now().toEpochMilli());
        String relativePath = String.format("%s/%d/%d/%d_%s.%s", 
            PRIVATE_SPEAKING_DIR, userId, sectionHistoryId, partId, timestamp, extension);
        
        // Create full path
        Path fullPath = Paths.get(uploadDir, relativePath);
        
        // Create directories if they don't exist
        Files.createDirectories(fullPath.getParent());
        
        // Write file
        Files.write(fullPath, audioBytes);
        
        log.info("Stored audio file: {} (size: {} bytes)", relativePath, audioBytes.length);
        
        return relativePath;
    }
    
    @Override
    public String getAbsoluteFilePath(String relativePath) {
        return Paths.get(uploadDir, relativePath).toString();
    }
    
    @Override
    public boolean hasAccess(Long userId, String relativePath) {
        if (relativePath == null || !relativePath.startsWith(PRIVATE_SPEAKING_DIR)) {
            return false;
        }
        
        // Extract userId from path: private/speaking/{userId}/...
        String[] parts = relativePath.split("/");
        if (parts.length < 4) {
            return false;
        }
        
        try {
            Long fileUserId = Long.parseLong(parts[2]);
            return fileUserId.equals(userId);
        } catch (NumberFormatException e) {
            log.error("Invalid userId in path: {}", relativePath, e);
            return false;
        }
    }
    
    @Override
    public boolean deleteAudioFile(String relativePath) {
        try {
            Path fullPath = Paths.get(uploadDir, relativePath);
            return Files.deleteIfExists(fullPath);
        } catch (IOException e) {
            log.error("Failed to delete audio file: {}", relativePath, e);
            return false;
        }
    }
    
    /**
     * Get file extension from MIME type.
     */
    private String getExtensionFromMimeType(String mimeType) {
        if (mimeType == null) {
            return "webm"; // Default for browser recording
        }

        String normalized = mimeType.toLowerCase(Locale.ROOT).trim();
        int codecIndex = normalized.indexOf(';');
        if (codecIndex > 0) {
            normalized = normalized.substring(0, codecIndex).trim();
        }

        // Handle common audio MIME types from browser + mobile clients
        return switch (normalized) {
            case "audio/mp3", "audio/mpeg", "audio/mpeg3", "audio/x-mp3", "audio/mpg" -> "mp3";
            case "audio/wav", "audio/wave", "audio/x-wav" -> "wav";
            case "audio/webm", "video/webm" -> "webm";
            case "audio/ogg", "audio/opus", "application/ogg" -> "ogg";
            case "audio/m4a", "audio/mp4", "audio/x-m4a", "audio/mp4a-latm" -> "m4a";
            case "audio/aac", "audio/x-aac" -> "aac";
            case "audio/3gp", "audio/3gpp", "audio/3gpp2" -> "3gp";
            case "audio/amr", "audio/amr-wb" -> "amr";
            default -> "webm"; // Default
        };
    }
}
