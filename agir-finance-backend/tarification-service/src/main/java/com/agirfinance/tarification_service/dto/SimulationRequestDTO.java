package com.agirfinance.tarification_service.dto;

import com.agirfinance.tarification_service.domain.TypeOperation;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.math.BigDecimal;

@Data
public class SimulationRequestDTO {

    @NotNull(message = "Le type d'opération est obligatoire")
    private TypeOperation typeOperation;

    @NotNull(message = "Le montant est obligatoire")
    @DecimalMin(value = "0.0", message = "Le montant doit être positif")
    private BigDecimal montantInitial;

    // Utilisé spécifiquement pour simuler une pénalité de retard
    private Integer joursRetard; 
}
