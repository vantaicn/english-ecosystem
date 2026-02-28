package com.us.aivstep.repository;

import com.us.aivstep.entity.Topic;
import com.us.aivstep.enums.forum.TopicType;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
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

    /**
     * Finds a topic by its name and type.
     */
    java.util.Optional<Topic> findByNameAndType(String name, TopicType type);

    /**
     * Finds topics by type with pagination.
     */
    Page<Topic> findByType(TopicType type, Pageable pageable);
}
