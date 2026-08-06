package com.agirfinance.mobilemoney_service.mapper;

import com.agirfinance.mobilemoney_service.domain.TransactionMobileMoney;
import com.agirfinance.mobilemoney_service.dto.TransactionResponseDTO;
import org.springframework.stereotype.Component;

@Component
public class MobileMoneyMapper {

    public TransactionResponseDTO toResponseDTO(TransactionMobileMoney transaction) {
        if (transaction == null) return null;

        return TransactionResponseDTO.builder()
                .id(transaction.getId())
                .clientId(transaction.getClientId())
                .operateur(transaction.getOperateur())
                .typeOperation(transaction.getTypeOperation())
                .montant(transaction.getMontant())
                .numeroTelephone(transaction.getNumeroTelephone())
                .statut(transaction.getStatut())
                .referenceExterne(transaction.getReferenceExterne())
                .createdAt(transaction.getCreatedAt())
                .build();
    }
}
