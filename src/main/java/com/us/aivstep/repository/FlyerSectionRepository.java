package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerSection;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerSection entity.
 */
@Repository
public interface FlyerSectionRepository extends JpaRepository<FlyerSection, Long>, 
        JpaSpecificationExecutor<FlyerSection> {
    
    /**
     * Find all sections belonging to a specific test.
     */
    List<FlyerSection> findByTestId(Long testId);
    
    /**
     * Count sections by test ID.
     */
    Long countByTestId(Long testId);
    
    /**
     * Find sections by skill type.
     */
    Page<FlyerSection> findBySkill(EFlyerSkill skill, Pageable pageable);
    
    /**
     * Find sections by test ID and skill.
     */
    List<FlyerSection> findByTestIdAndSkill(Long testId, EFlyerSkill skill);
    
    /**
     * Find standalone sections (not belonging to any test).
     */
    Page<FlyerSection> findByTestIsNull(Pageable pageable);
    
    /**
     * Find all sections belonging to tests (not standalone).
     */
    Page<FlyerSection> findByTestIsNotNull(Pageable pageable);
}
