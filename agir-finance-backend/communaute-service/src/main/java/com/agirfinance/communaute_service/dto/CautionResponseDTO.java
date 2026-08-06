package com.agirfinance.communaute_service.dto;

import com.agirfinance.communaute_service.domain.StatutCaution;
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
public class CautionResponseDTO {
    private UUID id;
    private UUID emprunteurId;
    private UUID garantId;
    private UUID demandeCreditId;
    private BigDecimal montantGaranti;
    private StatutCaution statut;
    private String commentaireGarant;
    private LocalDateTime createdAt;
}
