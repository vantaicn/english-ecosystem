package com.us.aivstep.repository;

import com.us.aivstep.entity.Notification;
import com.us.aivstep.enums.forum.NotificationStatus;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface NotificationRepository extends JpaRepository<Notification, Long> {
    
    /**
     * Find all notifications for a user with pagination.
     *
     * @param userId the user ID
     * @param pageable pagination information
     * @return page of notifications
     */
    Page<Notification> findByUserIdOrderByCreatedAtDesc(Long userId, Pageable pageable);
    
    /**
     * Find all unread notifications for a user.
     *
     * @param userId the user ID
     * @return list of unread notifications
     */
    List<Notification> findByUserIdAndStatusOrderByCreatedAtDesc(Long userId, NotificationStatus status);
    
    /**
     * Count unread notifications for a user.
     *
     * @param userId the user ID
     * @return count of unread notifications
     */
    Long countByUserIdAndStatus(Long userId, NotificationStatus status);
}

