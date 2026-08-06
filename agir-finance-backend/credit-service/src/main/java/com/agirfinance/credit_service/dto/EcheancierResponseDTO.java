package com.agirfinance.credit_service.dto;

import com.agirfinance.credit_service.domain.StatutEcheance;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class EcheancierResponseDTO {
    private UUID id;
    private UUID creditId;
    private BigDecimal montantDu;
    private LocalDate dateEcheance;
    private StatutEcheance statut;
}
