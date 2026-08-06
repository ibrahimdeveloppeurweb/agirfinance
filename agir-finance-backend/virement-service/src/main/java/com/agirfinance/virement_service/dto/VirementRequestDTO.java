package com.agirfinance.virement_service.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.math.BigDecimal;
import java.util.UUID;

@Data
public class VirementRequestDTO {

    @NotNull(message = "Le compte expéditeur est obligatoire")
    private UUID compteExpediteurId;

    @NotNull(message = "Le compte bénéficiaire est obligatoire")
    private UUID compteBeneficiaireId;

    @NotNull(message = "Le montant est obligatoire")
    @DecimalMin(value = "10.0", message = "Le montant minimum pour un virement est de 10")
    private BigDecimal montant;

    private String motif;
}
