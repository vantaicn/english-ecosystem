package com.us.aivstep.repository;

import com.us.aivstep.entity.Notebook;
import com.us.aivstep.enums.notebook.NotebookType;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface NotebookRepository extends JpaRepository<Notebook, Long> {

    Optional<Notebook> findByOwnerIdAndType(Long ownerId, NotebookType type);
}
