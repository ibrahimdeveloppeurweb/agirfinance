package com.agirfinance.groupe_service.repository;

import com.agirfinance.groupe_service.domain.MembreGroupe;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface MembreRepository extends JpaRepository<MembreGroupe, UUID> {
    List<MembreGroupe> findByGroupeId(UUID groupeId);
    Optional<MembreGroupe> findByGroupeIdAndClientId(UUID groupeId, UUID clientId);
}
