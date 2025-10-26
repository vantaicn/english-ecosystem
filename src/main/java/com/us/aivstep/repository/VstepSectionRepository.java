package com.us.aivstep.repository;

import com.us.aivstep.entity.VstepSection;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for VstepSection entity operations.
 */
@Repository
public interface VstepSectionRepository extends JpaRepository<VstepSection, Long>,
        JpaSpecificationExecutor<VstepSection> {
    
    /**
     * Find all sections belonging to a test.
     *
     * @param testId the test ID
     * @return List of sections
     */
    List<VstepSection> findByTestId(Long testId);
    
    /**
     * Find standalone sections (not belonging to any test).
     *
     * @return List of standalone sections
     */
    List<VstepSection> findByTestIsNull();
    
    /**
     * Count sections for a test.
     *
     * @param testId the test ID
     * @return count of sections
     */
    @Query("SELECT COUNT(vs) FROM VstepSection vs WHERE vs.test.id = :testId")
    Long countByTestId(@Param("testId") Long testId);
}
