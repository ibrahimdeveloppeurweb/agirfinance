package com.agirfinance.virement_service.repository;

import com.agirfinance.virement_service.domain.Virement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface VirementRepository extends JpaRepository<Virement, UUID> {
    
    @Query("SELECT v FROM Virement v WHERE v.compteExpediteurId = :compteId OR v.compteBeneficiaireId = :compteId ORDER BY v.createdAt DESC")
    List<Virement> findHistoriqueByCompteId(UUID compteId);
    
    Optional<Virement> findByReferenceTransaction(String referenceTransaction);
}
