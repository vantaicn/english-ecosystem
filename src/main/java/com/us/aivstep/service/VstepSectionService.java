package com.us.aivstep.service;

import com.us.aivstep.dto.vstep.AssembleVstepTestRequest;
import com.us.aivstep.dto.vstep.CreateListeningSectionRequest;
import com.us.aivstep.dto.vstep.CreateReadingSectionRequest;
import com.us.aivstep.dto.vstep.CreateSpeakingSectionRequest;
import com.us.aivstep.dto.vstep.CreateWritingSectionRequest;
import com.us.aivstep.dto.vstep.CreateVstepSectionResponse;
import com.us.aivstep.dto.vstep.UpdateListeningSectionRequest;
import com.us.aivstep.dto.vstep.UpdateReadingSectionRequest;
import com.us.aivstep.dto.vstep.UpdateSpeakingSectionRequest;
import com.us.aivstep.dto.vstep.UpdateWritingSectionRequest;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.dto.vstep.admin.AdminListeningSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminReadingSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminSpeakingSectionResponse;
import com.us.aivstep.dto.vstep.admin.AdminWritingSectionResponse;
import com.us.aivstep.enums.vstep.EVstepSkill;
import com.us.aivstep.dto.vstep.VstepSectionDetailResponse;
import com.us.aivstep.dto.vstep.VstepSectionListResponse;
import com.us.aivstep.enums.vstep.EVstepSkill;
import java.util.List;
import java.util.Map;
import org.springframework.data.domain.Pageable;
import org.springframework.web.multipart.MultipartFile;

/**
 * Service interface for VSTEP Section operations.
 */
public interface VstepSectionService {
    

    /**
     * Create a new VSTEP Listening section with full data (parts, transcripts, questions).
     *
     * @param request the listening section creation request
     * @param audioFiles list of audio files for each part (index matches part order)
     * @return response containing created section details
     */
    CreateVstepSectionResponse createListeningSection(CreateListeningSectionRequest request, List<MultipartFile> audioFiles);
    
    /**
     * Create a new VSTEP Reading section with full data (parts with passages and questions).
     *
     * @param request the reading section creation request
     * @return response containing created section details
     */
    CreateVstepSectionResponse createReadingSection(CreateReadingSectionRequest request);
    
    /**
     * Create a new VSTEP Writing section with full data (parts with tasks and sample answers).
     *
     * @param request the writing section creation request
     * @return response containing created section details
     */
    CreateVstepSectionResponse createWritingSection(CreateWritingSectionRequest request);
    
    /**
     * Create a new VSTEP Speaking section with full data (parts with topics and sample transcripts).
     *
     * @param request the speaking section creation request
     * @return response containing created section details
     */
    CreateVstepSectionResponse createSpeakingSection(CreateSpeakingSectionRequest request);
    
    /**
     * Assemble a full VSTEP test from 4 existing standalone sections.
     *
     * @param request contains the test name and IDs of the 4 sections (L, R, W, S)
     * @return response containing the created test details
     */
    Map<String, Object> assembleFullTest(AssembleVstepTestRequest request);
    
    /**
     * Get all VSTEP sections with optional filters.
     *
     * @param skill optional skill filter
     * @param testId optional test ID filter
     * @param standalone optional standalone filter
     * @param pageable pagination parameters
     * @param userId user ID for progress tracking (optional)
     * @return paginated list of sections
     */
    VstepSectionListResponse getAllVstepSections(
            EVstepSkill skill,
            Long testId,
            Boolean standalone,
            Pageable pageable,
            Long userId
    );
    
    /**
     * Get a VSTEP section by ID with basic info and user histories.
     *
     * @param id section ID
     * @param userId user ID for progress tracking (optional)
     * @return section detail response with user histories
     */
    VstepSectionDetailResponse getVstepSectionById(Long id, Long userId);
    
    /**
     * Update an existing VSTEP Listening section (Full replacement).
     *
     * @param id section ID
     * @param request the listening section update request
     * @param audioFiles list of new audio files (only for parts that changed audio)
     * @return response containing updated section details
     */
    VstepSectionDetailResponse updateListeningSection(Long id, UpdateListeningSectionRequest request, List<MultipartFile> audioFiles);
    
    /**
     * Update an existing VSTEP Reading section (Full replacement).
     *
     * @param id section ID
     * @param request the reading section update request
     * @return response containing updated section details
     */
    VstepSectionDetailResponse updateReadingSection(Long id, UpdateReadingSectionRequest request);
    
    /**
     * Update an existing VSTEP Writing section (Full replacement).
     *
     * @param id section ID
     * @param request the writing section update request
     * @return response containing updated section details
     */
    VstepSectionDetailResponse updateWritingSection(Long id, UpdateWritingSectionRequest request);
    
    /**
     * Update an existing VSTEP Speaking section (Full replacement).
     *
     * @param id section ID
     * @param request the speaking section update request
     * @return response containing updated section details
     */
    VstepSectionDetailResponse updateSpeakingSection(Long id, UpdateSpeakingSectionRequest request);
    
    /**
     * Delete a VSTEP section (soft delete).
     *
     * @param id section ID
     */
    void deleteVstepSection(Long id);
    
    /**
     * Get Listening section details for Admin.
     */
    AdminListeningSectionResponse getListeningSectionAdmin(Long id);
    
    /**
     * Get Reading section details for Admin.
     */
    AdminReadingSectionResponse getReadingSectionAdmin(Long id);
    
    /**
     * Get Writing section details for Admin.
     */
    AdminWritingSectionResponse getWritingSectionAdmin(Long id);
    
    /**
     * Get Speaking section details for Admin.
     */
    AdminSpeakingSectionResponse getSpeakingSectionAdmin(Long id);
}
