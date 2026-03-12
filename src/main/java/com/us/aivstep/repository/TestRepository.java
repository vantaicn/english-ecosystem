package com.us.aivstep.repository;

import com.us.aivstep.entity.Test;
import com.us.aivstep.enums.vstep.ETestLabel;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for Test entity operations.
 */
@Repository
public interface TestRepository extends JpaRepository<Test, Long>, JpaSpecificationExecutor<Test> {
    
    /**
     * Find tests by label with pagination.
     *
     * @param testLabel the test label (VSTEP, FLYER)
     * @param pageable  pagination information
     * @return Page of tests
     */
    Page<Test> findByTestLabel(ETestLabel testLabel, Pageable pageable);

    /**
     * Find all tests by label with sort.
     */
    List<Test> findByTestLabel(ETestLabel testLabel, Sort sort);
}
