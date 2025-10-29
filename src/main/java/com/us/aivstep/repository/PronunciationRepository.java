package com.us.aivstep.repository;

import com.us.aivstep.entity.Pronunciation;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PronunciationRepository extends JpaRepository<Pronunciation, Long> {
    Optional<Pronunciation> findById(Long id);
}
