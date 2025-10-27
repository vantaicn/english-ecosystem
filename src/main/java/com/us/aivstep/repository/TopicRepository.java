package com.us.aivstep.repository;

import com.us.aivstep.entity.Topic;
import com.us.aivstep.enums.forum.TopicType;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for topic operations.
 */
@Repository
public interface TopicRepository extends JpaRepository<Topic, Long> {

    /**
     * Finds topics by type.
     *
     * @param type the topic type
     * @return list of topics with the specified type
     */
    List<Topic> findByType(TopicType type);
}
