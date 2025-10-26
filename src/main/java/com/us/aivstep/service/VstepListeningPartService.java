package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.CreateListeningPartRequest;
import com.us.aivstep.dto.vstep.ListeningPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateListeningPartRequest;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for VstepListeningPart operations.
 */
public interface VstepListeningPartService {

    /**
     * Create a new listening part.
     */
    ListeningPartDetailResponse createListeningPart(CreateListeningPartRequest request);

    /**
     * Get all listening parts with pagination and optional filters.
     */
    Page<ListeningPartDetailResponse> getAllListeningParts(Long sectionId, Pageable pageable);

    /**
     * Get a listening part by ID.
     */
    ListeningPartDetailResponse getListeningPartById(Long id);

    /**
     * Update a listening part.
     */
    ListeningPartDetailResponse updateListeningPart(Long id, UpdateListeningPartRequest request);

    /**
     * Delete a listening part.
     */
    void deleteListeningPart(Long id);
}
