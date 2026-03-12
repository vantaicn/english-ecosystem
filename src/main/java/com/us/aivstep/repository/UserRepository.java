package com.us.aivstep.repository;

import com.us.aivstep.entity.User;
import java.util.Date;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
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

    /**
     * Returns IDs of ACTIVE users who have had NO learning activity today.
     * Checks across all history tables: vocabulary/grammar/pronunciation learning,
     * all exercise types, and all VSTEP/Flyer test sessions.
     *
     * @param startOfDay start of today (midnight)
     * @return list of inactive user IDs
     */
    @Query(value = """
        SELECT u.id FROM users u
        WHERE u.status = 'ACTIVE'
          AND u.id NOT IN (
            SELECT learner_id FROM learn_vocabulary_histories     WHERE learned_at  >= :startOfDay
            UNION
            SELECT learner_id FROM learn_grammar_histories        WHERE learned_at  >= :startOfDay
            UNION
            SELECT learner_id FROM learn_pronunciation_histories  WHERE learned_at  >= :startOfDay
            UNION
            SELECT learner_id FROM listening_exercise_histories   WHERE learned_at  >= :startOfDay
            UNION
            SELECT learner_id FROM grammar_exercise_histories     WHERE learned_at  >= :startOfDay
            UNION
            SELECT learner_id FROM pronunciation_exercise_histories WHERE learned_at >= :startOfDay
            UNION
            SELECT user_id    FROM vstep_section_histories        WHERE start_time  >= :startOfDay
            UNION
            SELECT user_id    FROM full_vstep_test_histories      WHERE start_time  >= :startOfDay
            UNION
            SELECT user_id    FROM flyer_section_histories        WHERE start_time  >= :startOfDay
            UNION
            SELECT user_id    FROM full_flyer_test_histories      WHERE start_time  >= :startOfDay
          )
        """, nativeQuery = true)
    List<Long> findInactiveUsersToday(@Param("startOfDay") Date startOfDay);
}
