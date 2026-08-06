package com.agirfinance.credit_service.repository;

import com.agirfinance.credit_service.domain.Echeancier;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface EcheancierRepository extends JpaRepository<Echeancier, UUID> {
    List<Echeancier> findByCreditId(UUID creditId);
}
