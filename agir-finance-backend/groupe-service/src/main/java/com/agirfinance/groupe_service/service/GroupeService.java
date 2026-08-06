package com.agirfinance.groupe_service.service;

import com.agirfinance.groupe_service.domain.*;
import com.agirfinance.groupe_service.dto.GroupeRequestDTO;
import com.agirfinance.groupe_service.dto.GroupeResponseDTO;
import com.agirfinance.groupe_service.mapper.GroupeMapper;
import com.agirfinance.groupe_service.repository.GroupeRepository;
import com.agirfinance.groupe_service.repository.MembreRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class GroupeService {

    private final GroupeRepository groupeRepository;
    private final MembreRepository membreRepository;
    private final GroupeMapper groupeMapper;

    private static final int MAX_MEMBRES = 8;

    @Transactional
    public GroupeResponseDTO creerGroupe(GroupeRequestDTO request) {
        log.info("Création du groupe solidaire: {}", request.getNom());

        GroupeSolidaire groupe = GroupeSolidaire.builder()
                .nom(request.getNom())
                .createurId(request.getCreateurId())
                .points(100) // Points initiaux
                .statut(StatutGroupe.ACTIF)
                .build();

        GroupeSolidaire savedGroupe = groupeRepository.save(groupe);

        MembreGroupe membreCreateur = MembreGroupe.builder()
                .groupe(savedGroupe)
                .clientId(request.getCreateurId())
                .statut(StatutMembre.ACTIF) // Le créateur est actif par défaut
                .role(RoleMembre.CREATEUR)
                .build();

        membreRepository.save(membreCreateur);
        savedGroupe.getMembres().add(membreCreateur);

        return groupeMapper.toResponseDTO(savedGroupe);
    }

    @Transactional
    public void rejoindreGroupe(UUID groupeId, UUID clientId) {
        GroupeSolidaire groupe = groupeRepository.findById(groupeId)
                .orElseThrow(() -> new RuntimeException("Groupe introuvable"));

        if (groupe.getMembres().size() >= MAX_MEMBRES) {
            throw new RuntimeException("Le groupe a atteint sa taille maximale de " + MAX_MEMBRES + " membres.");
        }

        if (membreRepository.findByGroupeIdAndClientId(groupeId, clientId).isPresent()) {
            throw new RuntimeException("Ce client a déjà fait une demande ou est déjà membre du groupe.");
        }

        MembreGroupe nouvelleDemande = MembreGroupe.builder()
                .groupe(groupe)
                .clientId(clientId)
                .statut(StatutMembre.EN_ATTENTE_VALIDATION)
                .role(RoleMembre.MEMBRE)
                .build();

        membreRepository.save(nouvelleDemande);
        log.info("Client {} a demandé à rejoindre le groupe {}", clientId, groupeId);
    }

    @Transactional
    public void validerMembre(UUID groupeId, UUID membreId, boolean accepter) {
        GroupeSolidaire groupe = groupeRepository.findById(groupeId)
                .orElseThrow(() -> new RuntimeException("Groupe introuvable"));

        MembreGroupe membre = membreRepository.findById(membreId)
                .orElseThrow(() -> new RuntimeException("Membre introuvable"));

        if (!membre.getGroupe().getId().equals(groupeId)) {
            throw new RuntimeException("Ce membre n'appartient pas à ce groupe.");
        }

        if (accepter) {
            long membresActifs = groupe.getMembres().stream()
                    .filter(m -> m.getStatut() == StatutMembre.ACTIF)
                    .count();
            
            if (membresActifs >= MAX_MEMBRES) {
                throw new RuntimeException("Le groupe est plein.");
            }
            membre.setStatut(StatutMembre.ACTIF);
        } else {
            membre.setStatut(StatutMembre.REJETE);
        }

        membreRepository.save(membre);
    }

    public GroupeResponseDTO getDetailsGroupe(UUID id) {
        GroupeSolidaire groupe = groupeRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Groupe introuvable"));
        return groupeMapper.toResponseDTO(groupe);
    }
}
