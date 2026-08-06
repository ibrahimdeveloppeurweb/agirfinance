package com.agirfinance.credit_service.dto;

import com.agirfinance.credit_service.domain.TypeCredit;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.Data;

import java.math.BigDecimal;
import java.util.UUID;

@Data
public class CreditRequestDTO {

    @NotNull(message = "L'ID du client est obligatoire")
    private UUID clientId;

    @NotNull(message = "Le montant est obligatoire")
    @Positive(message = "Le montant doit être positif")
    private BigDecimal montant;

    @NotNull(message = "La durée est obligatoire")
    @Positive(message = "La durée doit être positive")
    private Integer dureeMois;

    @NotNull(message = "Le type de crédit est obligatoire")
    private TypeCredit typeCredit;
}
