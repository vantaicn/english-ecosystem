package com.us.aivstep.repository;

import com.us.aivstep.entity.FeatureList;
import com.us.aivstep.enums.user.ERole;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface FeatureListRepository extends JpaRepository<FeatureList, Integer> {

    List<FeatureList> findByIsPlusTrueAndIsActiveTrueAndRole(ERole role);

    List<FeatureList> findByIsPlusTrue();

    Optional<FeatureList> findByCode(String code);
}
