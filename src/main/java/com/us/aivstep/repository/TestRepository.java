package com.us.aivstep.repository;

import com.us.aivstep.entity.Test;
import com.us.aivstep.enums.vstep.ETestLabel;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for Test entity operations.
 */
@Repository
public interface TestRepository extends JpaRepository<Test, Long> {
    
    /**
     * Find tests by label with pagination.
     *
     * @param testLabel the test label (VSTEP, FLYER)
     * @param pageable  pagination information
     * @return Page of tests
     */
    Page<Test> findByTestLabel(ETestLabel testLabel, Pageable pageable);
}
