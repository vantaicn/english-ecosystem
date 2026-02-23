package com.us.aivstep.repository;

import com.us.aivstep.entity.User;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByFullname(String fullname);

    Optional<User> findByEmail(String email);

    Optional<User> findById(Long id);

    Optional<User> findByVerificationCode(String verificationCode);
}
