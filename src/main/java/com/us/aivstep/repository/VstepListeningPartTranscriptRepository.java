package com.us.aivstep.repository;

import com.us.aivstep.entity.VstepListeningPartTranscript;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository for VstepListeningPartTranscript entity.
 */
@Repository
public interface VstepListeningPartTranscriptRepository extends JpaRepository<VstepListeningPartTranscript, Long> {
    
    /**
     * Find all transcripts by their IDs.
     */
    List<VstepListeningPartTranscript> findAllByIdIn(List<Long> ids);
}
