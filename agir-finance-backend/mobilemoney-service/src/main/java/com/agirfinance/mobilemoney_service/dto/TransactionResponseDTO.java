package com.agirfinance.mobilemoney_service.dto;

import com.agirfinance.mobilemoney_service.domain.OperateurMobile;
import com.agirfinance.mobilemoney_service.domain.StatutTransaction;
import com.agirfinance.mobilemoney_service.domain.TypeOperation;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TransactionResponseDTO {
    private UUID id;
    private UUID clientId;
    private OperateurMobile operateur;
    private TypeOperation typeOperation;
    private BigDecimal montant;
    private String numeroTelephone;
    private StatutTransaction statut;
    private String referenceExterne;
    private LocalDateTime createdAt;
}
