package com.agirfinance.tarification_service.repository;

import com.agirfinance.tarification_service.domain.RegleTarification;
import com.agirfinance.tarification_service.domain.TypeOperation;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface TarificationRepository extends JpaRepository<RegleTarification, UUID> {
    Optional<RegleTarification> findByTypeOperation(TypeOperation typeOperation);
}
