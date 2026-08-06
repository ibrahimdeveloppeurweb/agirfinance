package com.agirfinance.franchise_service.service;

import com.agirfinance.franchise_service.domain.AgentFranchise;
import com.agirfinance.franchise_service.domain.StatutAgent;
import com.agirfinance.franchise_service.dto.AgentRequestDTO;
import com.agirfinance.franchise_service.dto.AgentResponseDTO;
import com.agirfinance.franchise_service.mapper.AgentMapper;
import com.agirfinance.franchise_service.repository.AgentRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class AgentService {

    private final AgentRepository agentRepository;
    private final AgentMapper agentMapper;

    @Transactional
    public AgentResponseDTO onboardAgent(AgentRequestDTO requestDTO) {
        log.info("Demande d'onboarding pour l'agent: {}", requestDTO.getNomBoutique());

        if (agentRepository.existsByTelephone(requestDTO.getTelephone())) {
            throw new RuntimeException("Un agent avec ce numéro de téléphone existe déjà.");
        }

        AgentFranchise agent = AgentFranchise.builder()
                .nomBoutique(requestDTO.getNomBoutique())
                .nomGerant(requestDTO.getNomGerant())
                .telephone(requestDTO.getTelephone())
                .latitude(requestDTO.getLatitude())
                .longitude(requestDTO.getLongitude())
                .statut(StatutAgent.EN_ATTENTE)
                .tauxCommission(new BigDecimal("0.02")) // Par défaut 2% de commission
                .soldeCommission(BigDecimal.ZERO)
                .build();

        AgentFranchise savedAgent = agentRepository.save(agent);
        return agentMapper.toResponseDTO(savedAgent);
    }

    @Transactional
    public AgentResponseDTO approuverAgent(UUID id) {
        AgentFranchise agent = agentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Agent introuvable"));
        
        agent.setStatut(StatutAgent.ACTIF);
        AgentFranchise updatedAgent = agentRepository.save(agent);
        log.info("Agent approuvé: {}", updatedAgent.getNomBoutique());
        
        return agentMapper.toResponseDTO(updatedAgent);
    }

    public List<AgentResponseDTO> getAgentsProches(Double latitude, Double longitude) {
        // Logique simplifiée : retourne tous les agents actifs. 
        // Dans une V2 avec PostGIS, on ferait un filtrage par rayon.
        return agentRepository.findByStatut(StatutAgent.ACTIF).stream()
                .map(agentMapper::toResponseDTO)
                .collect(Collectors.toList());
    }

    @Transactional
    public void crediterCommission(UUID id, BigDecimal montantTransaction) {
        AgentFranchise agent = agentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Agent introuvable"));

        BigDecimal commission = montantTransaction.multiply(agent.getTauxCommission());
        agent.setSoldeCommission(agent.getSoldeCommission().add(commission));
        
        agentRepository.save(agent);
        log.info("Commission de {} créditée à l'agent {}", commission, agent.getNomBoutique());
    }
}
