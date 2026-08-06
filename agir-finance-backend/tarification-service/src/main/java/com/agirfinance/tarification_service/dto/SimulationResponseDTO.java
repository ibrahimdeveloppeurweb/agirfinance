package com.agirfinance.tarification_service.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SimulationResponseDTO {
    private BigDecimal montantInitial;
    private BigDecimal montantFrais;
    private BigDecimal montantTotal; // Montant initial + Frais (ou montant à prélever)
    private String explication;
}
