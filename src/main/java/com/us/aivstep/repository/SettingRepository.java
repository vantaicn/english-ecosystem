package com.us.aivstep.repository;

import com.us.aivstep.entity.Setting;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface SettingRepository extends JpaRepository<Setting, Integer> {

    Optional<Setting> findByName(String name);
}
