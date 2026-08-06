package com.agirfinance.franchise_service.mapper;

import com.agirfinance.franchise_service.domain.AgentFranchise;
import com.agirfinance.franchise_service.dto.AgentRequestDTO;
import com.agirfinance.franchise_service.dto.AgentResponseDTO;
import org.springframework.stereotype.Component;

@Component
public class AgentMapper {

    public AgentResponseDTO toResponseDTO(AgentFranchise agent) {
        if (agent == null) return null;
        
        return AgentResponseDTO.builder()
                .id(agent.getId())
                .nomBoutique(agent.getNomBoutique())
                .nomGerant(agent.getNomGerant())
                .telephone(agent.getTelephone())
                .statut(agent.getStatut())
                .latitude(agent.getLatitude())
                .longitude(agent.getLongitude())
                .tauxCommission(agent.getTauxCommission())
                .soldeCommission(agent.getSoldeCommission())
                .build();
    }
}
