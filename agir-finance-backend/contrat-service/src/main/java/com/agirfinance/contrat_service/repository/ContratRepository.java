package com.agirfinance.contrat_service.repository;

import com.agirfinance.contrat_service.domain.DocumentContrat;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface ContratRepository extends JpaRepository<DocumentContrat, UUID> {
    List<DocumentContrat> findByClientIdOrderByCreatedAtDesc(UUID clientId);
    Optional<DocumentContrat> findByReferenceEntiteAndTypeContrat(String referenceEntite, String typeContrat);
}
