package com.agirfinance.virement_service.dto;

import com.agirfinance.virement_service.domain.StatutVirement;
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
public class VirementResponseDTO {
    private UUID id;
    private UUID compteExpediteurId;
    private UUID compteBeneficiaireId;
    private BigDecimal montant;
    private String motif;
    private String referenceTransaction;
    private StatutVirement statut;
    private LocalDateTime createdAt;
}
