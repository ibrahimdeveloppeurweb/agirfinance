package com.agirfinance.compte_service.repository;

import com.agirfinance.compte_service.domain.TransactionCompte;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface TransactionCompteRepository extends JpaRepository<TransactionCompte, UUID> {
    List<TransactionCompte> findByCompteIdOrderByCreatedAtDesc(UUID compteId);
}
