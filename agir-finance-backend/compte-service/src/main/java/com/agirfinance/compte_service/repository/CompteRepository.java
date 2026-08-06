package com.agirfinance.compte_service.repository;

import com.agirfinance.compte_service.domain.Compte;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface CompteRepository extends JpaRepository<Compte, UUID> {
    Optional<Compte> findByClientId(UUID clientId);
    Optional<Compte> findByNumeroCompte(String numeroCompte);
}
