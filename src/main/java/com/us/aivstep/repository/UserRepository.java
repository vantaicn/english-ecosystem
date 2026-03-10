package com.us.aivstep.repository;

import com.us.aivstep.entity.User;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByFullname(String fullname);

    Optional<User> findByEmail(String email);

    Optional<User> findByPhone(String phone);

    Optional<User> findById(Long id);

    Optional<User> findByVerificationCode(String verificationCode);

    /**
     * Returns all user IDs for broadcast operations (e.g. send notification to all users).
     *
     * @return list of user IDs
     */
    @Query("SELECT u.id FROM User u")
    List<Long> findAllUserIds();
}
