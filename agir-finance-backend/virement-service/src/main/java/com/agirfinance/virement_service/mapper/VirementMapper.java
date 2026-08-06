package com.agirfinance.virement_service.mapper;

import com.agirfinance.virement_service.domain.Virement;
import com.agirfinance.virement_service.dto.VirementResponseDTO;
import org.springframework.stereotype.Component;

@Component
public class VirementMapper {

    public VirementResponseDTO toResponseDTO(Virement virement) {
        if (virement == null) return null;

        return VirementResponseDTO.builder()
                .id(virement.getId())
                .compteExpediteurId(virement.getCompteExpediteurId())
                .compteBeneficiaireId(virement.getCompteBeneficiaireId())
                .montant(virement.getMontant())
                .motif(virement.getMotif())
                .referenceTransaction(virement.getReferenceTransaction())
                .statut(virement.getStatut())
                .createdAt(virement.getCreatedAt())
                .build();
    }
}
