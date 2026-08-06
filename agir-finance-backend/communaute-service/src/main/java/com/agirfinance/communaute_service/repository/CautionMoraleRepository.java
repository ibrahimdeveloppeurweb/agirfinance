package com.agirfinance.communaute_service.repository;

import com.agirfinance.communaute_service.domain.CautionMorale;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface CautionMoraleRepository extends JpaRepository<CautionMorale, UUID> {
    List<CautionMorale> findByGarantIdOrderByCreatedAtDesc(UUID garantId);
    List<CautionMorale> findByEmprunteurIdOrderByCreatedAtDesc(UUID emprunteurId);
    List<CautionMorale> findByDemandeCreditId(UUID demandeCreditId);
}
