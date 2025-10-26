package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.CreateSpeakingPartRequest;
import com.us.aivstep.dto.vstep.SpeakingPartDetailResponse;
import com.us.aivstep.dto.vstep.UpdateSpeakingPartRequest;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for managing speaking parts.
 */
public interface VstepSpeakingPartService {

    /**
     * Create a new speaking part.
     *
     * @param request the creation request
     * @return the created speaking part
     */
    SpeakingPartDetailResponse createSpeakingPart(CreateSpeakingPartRequest request);

    /**
     * Get all speaking parts with pagination.
     *
     * @param sectionId optional section ID filter
     * @param pageable pagination information
     * @return page of speaking parts
     */
    Page<SpeakingPartDetailResponse> getAllSpeakingParts(Long sectionId, Pageable pageable);

    /**
     * Get speaking part by ID.
     *
     * @param id the speaking part ID
     * @return the speaking part
     */
    SpeakingPartDetailResponse getSpeakingPartById(Long id);

    /**
     * Update a speaking part.
     *
     * @param id the speaking part ID
     * @param request the update request
     * @return the updated speaking part
     */
    SpeakingPartDetailResponse updateSpeakingPart(Long id, UpdateSpeakingPartRequest request);

    /**
     * Delete a speaking part.
     *
     * @param id the speaking part ID
     */
    void deleteSpeakingPart(Long id);
}
