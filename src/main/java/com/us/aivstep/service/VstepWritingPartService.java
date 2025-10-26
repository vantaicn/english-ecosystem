package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.CreateWritingPartRequest;
import com.us.aivstep.dto.vstep.UpdateWritingPartRequest;
import com.us.aivstep.dto.vstep.WritingPartDetailResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Service interface for managing writing parts.
 */
public interface VstepWritingPartService {

    /**
     * Create a new writing part.
     *
     * @param request the creation request
     * @return the created writing part
     */
    WritingPartDetailResponse createWritingPart(CreateWritingPartRequest request);

    /**
     * Get all writing parts with pagination.
     *
     * @param sectionId optional section ID filter
     * @param pageable pagination information
     * @return page of writing parts
     */
    Page<WritingPartDetailResponse> getAllWritingParts(Long sectionId, Pageable pageable);

    /**
     * Get writing part by ID.
     *
     * @param id the writing part ID
     * @return the writing part
     */
    WritingPartDetailResponse getWritingPartById(Long id);

    /**
     * Update a writing part.
     *
     * @param id the writing part ID
     * @param request the update request
     * @return the updated writing part
     */
    WritingPartDetailResponse updateWritingPart(Long id, UpdateWritingPartRequest request);

    /**
     * Delete a writing part.
     *
     * @param id the writing part ID
     */
    void deleteWritingPart(Long id);
}
