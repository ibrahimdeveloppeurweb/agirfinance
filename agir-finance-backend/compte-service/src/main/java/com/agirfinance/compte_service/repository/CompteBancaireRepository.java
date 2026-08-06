package com.agirfinance.compte_service.repository;

import com.agirfinance.compte_service.domain.CompteBancaire;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface CompteBancaireRepository extends JpaRepository<CompteBancaire, UUID> {
    Optional<CompteBancaire> findByNumeroCompte(String numeroCompte);
    List<CompteBancaire> findByClientId(UUID clientId);
}
