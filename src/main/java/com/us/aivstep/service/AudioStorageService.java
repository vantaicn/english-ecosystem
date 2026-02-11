package com.us.aivstep.service;

import java.io.IOException;

/**
 * Service for managing audio file storage.
 */
public interface AudioStorageService {
    
    /**
     * Store audio file from base64 encoded string.
     * 
     * @param userId User ID who owns the audio
     * @param sectionHistoryId Section history ID
     * @param partId Part ID
     * @param audioBase64 Base64 encoded audio data (may include data URI prefix)
     * @param mimeType Audio MIME type (e.g., "audio/mp3", "audio/webm")
     * @return Relative path to the stored audio file
     * @throws IOException if file cannot be saved
     */
    String storeAudioFile(Long userId, Long sectionHistoryId, Long partId, 
                          String audioBase64, String mimeType) throws IOException;
    
    /**
     * Get absolute file path for an audio file.
     * 
     * @param relativePath Relative path from storeAudioFile
     * @return Absolute file path
     */
    String getAbsoluteFilePath(String relativePath);
    
    /**
     * Check if user has permission to access the audio file.
     * 
     * @param userId User ID requesting access
     * @param relativePath Relative path to the audio file
     * @return true if user has access, false otherwise
     */
    boolean hasAccess(Long userId, String relativePath);
    
    /**
     * Delete audio file.
     * 
     * @param relativePath Relative path to the audio file
     * @return true if deleted successfully, false otherwise
     */
    boolean deleteAudioFile(String relativePath);
}
