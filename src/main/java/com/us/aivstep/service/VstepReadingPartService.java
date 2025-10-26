package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.CreateReadingPartRequest;
import com.us.aivstep.dto.vstep.ReadingPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateReadingPartRequest;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for VstepReadingPart operations.
 */
public interface VstepReadingPartService {

    /**
     * Create a new reading part.
     */
    ReadingPartDetailResponse createReadingPart(CreateReadingPartRequest request);

    /**
     * Get all reading parts with pagination and optional filters.
     */
    Page<ReadingPartDetailResponse> getAllReadingParts(Long sectionId, Pageable pageable);

    /**
     * Get a reading part by ID.
     */
    ReadingPartDetailResponse getReadingPartById(Long id);

    /**
     * Update a reading part.
     */
    ReadingPartDetailResponse updateReadingPart(Long id, UpdateReadingPartRequest request);

    /**
     * Delete a reading part.
     */
    void deleteReadingPart(Long id);
}
