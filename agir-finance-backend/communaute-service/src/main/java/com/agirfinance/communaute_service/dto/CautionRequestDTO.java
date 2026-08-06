package com.agirfinance.communaute_service.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.math.BigDecimal;
import java.util.UUID;

@Data
public class CautionRequestDTO {

    @NotNull(message = "L'ID de l'emprunteur est obligatoire")
    private UUID emprunteurId;

    @NotNull(message = "L'ID du garant est obligatoire")
    private UUID garantId;

    @NotNull(message = "L'ID de la demande de crédit est obligatoire")
    private UUID demandeCreditId;

    @NotNull(message = "Le montant garanti est obligatoire")
    @DecimalMin(value = "1000.0", message = "Le montant garanti doit être au moins 1000")
    private BigDecimal montantGaranti;
}
