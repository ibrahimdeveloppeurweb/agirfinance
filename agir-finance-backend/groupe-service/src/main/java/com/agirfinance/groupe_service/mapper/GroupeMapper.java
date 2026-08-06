package com.agirfinance.groupe_service.mapper;

import com.agirfinance.groupe_service.domain.GroupeSolidaire;
import com.agirfinance.groupe_service.domain.MembreGroupe;
import com.agirfinance.groupe_service.dto.GroupeResponseDTO;
import com.agirfinance.groupe_service.dto.MembreDTO;
import org.springframework.stereotype.Component;

import java.util.stream.Collectors;

@Component
public class GroupeMapper {

    public GroupeResponseDTO toResponseDTO(GroupeSolidaire groupe) {
        if (groupe == null) return null;

        return GroupeResponseDTO.builder()
                .id(groupe.getId())
                .nom(groupe.getNom())
                .createurId(groupe.getCreateurId())
                .points(groupe.getPoints())
                .statut(groupe.getStatut())
                .createdAt(groupe.getCreatedAt())
                .membres(groupe.getMembres().stream()
                        .map(this::toMembreDTO)
                        .collect(Collectors.toList()))
                .build();
    }

    public MembreDTO toMembreDTO(MembreGroupe membre) {
        if (membre == null) return null;

        return MembreDTO.builder()
                .id(membre.getId())
                .clientId(membre.getClientId())
                .statut(membre.getStatut())
                .role(membre.getRole())
                .joinedAt(membre.getCreatedAt())
                .build();
    }
}
