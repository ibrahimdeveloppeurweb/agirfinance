package com.agirfinance.compte_service.dto;

import com.agirfinance.compte_service.domain.NiveauTier;
import com.agirfinance.compte_service.domain.StatutCompte;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CompteResponseDTO {
    private UUID id;
    private UUID clientId;
    private String numeroCompte;
    private BigDecimal solde;
    private StatutCompte statut;
    private NiveauTier niveauTier;
}
