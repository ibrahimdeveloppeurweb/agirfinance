package com.agirfinance.credit_service.mapper;

import com.agirfinance.credit_service.domain.Credit;
import com.agirfinance.credit_service.domain.Echeancier;
import com.agirfinance.credit_service.dto.CreditResponseDTO;
import com.agirfinance.credit_service.dto.EcheancierResponseDTO;
import org.springframework.stereotype.Component;

@Component
public class CreditMapper {

    public CreditResponseDTO toCreditResponseDTO(Credit credit) {
        if (credit == null) {
            return null;
        }
        return CreditResponseDTO.builder()
                .id(credit.getId())
                .clientId(credit.getClientId())
                .montant(credit.getMontant())
                .dureeMois(credit.getDureeMois())
                .taux(credit.getTaux())
                .typeCredit(credit.getTypeCredit())
                .statut(credit.getStatut())
                .dateDemande(credit.getDateDemande())
                .updatedAt(credit.getUpdatedAt())
                .build();
    }

    public EcheancierResponseDTO toEcheancierResponseDTO(Echeancier echeancier) {
        if (echeancier == null) {
            return null;
        }
        return EcheancierResponseDTO.builder()
                .id(echeancier.getId())
                .creditId(echeancier.getCredit() != null ? echeancier.getCredit().getId() : null)
                .montantDu(echeancier.getMontantDu())
                .dateEcheance(echeancier.getDateEcheance())
                .statut(echeancier.getStatut())
                .build();
    }
}
