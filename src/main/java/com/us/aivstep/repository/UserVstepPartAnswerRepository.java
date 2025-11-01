package com.us.aivstep.repository;

import com.us.aivstep.entity.UserVstepPartAnswer;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for UserVstepPartAnswer entity.
 */
@Repository
public interface UserVstepPartAnswerRepository extends JpaRepository<UserVstepPartAnswer, Long> {
    
    /**
     * Find all part answers by section history ID.
     */
    List<UserVstepPartAnswer> findByPartHistoryId(Long partHistoryId);
    
    /**
     * Find part answer by section history ID and part number.
     */
    UserVstepPartAnswer findByPartHistoryIdAndPartNumber(Long partHistoryId, Integer partNumber);
}
