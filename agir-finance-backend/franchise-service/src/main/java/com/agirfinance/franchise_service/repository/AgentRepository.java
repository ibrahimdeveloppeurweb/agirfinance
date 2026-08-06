package com.agirfinance.franchise_service.repository;

import com.agirfinance.franchise_service.domain.AgentFranchise;
import com.agirfinance.franchise_service.domain.StatutAgent;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface AgentRepository extends JpaRepository<AgentFranchise, UUID> {
    List<AgentFranchise> findByStatut(StatutAgent statut);
    boolean existsByTelephone(String telephone);
}
