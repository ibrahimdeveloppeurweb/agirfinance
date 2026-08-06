package com.agirfinance.credit_service.dto;

import com.agirfinance.credit_service.domain.StatutCredit;
import com.agirfinance.credit_service.domain.TypeCredit;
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
public class CreditResponseDTO {
    private UUID id;
    private UUID clientId;
    private BigDecimal montant;
    private Integer dureeMois;
    private BigDecimal taux;
    private TypeCredit typeCredit;
    private StatutCredit statut;
    private LocalDateTime dateDemande;
    private LocalDateTime updatedAt;
}
