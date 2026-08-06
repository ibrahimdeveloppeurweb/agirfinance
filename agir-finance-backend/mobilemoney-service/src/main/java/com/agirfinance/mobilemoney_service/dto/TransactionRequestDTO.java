package com.agirfinance.mobilemoney_service.dto;

import com.agirfinance.mobilemoney_service.domain.OperateurMobile;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.math.BigDecimal;
import java.util.UUID;

@Data
public class TransactionRequestDTO {

    @NotNull(message = "L'ID client est obligatoire")
    private UUID clientId;

    @NotNull(message = "L'opérateur est obligatoire")
    private OperateurMobile operateur;

    @NotNull(message = "Le montant est obligatoire")
    @DecimalMin(value = "100.0", message = "Le montant minimum est de 100")
    private BigDecimal montant;

    @NotBlank(message = "Le numéro de téléphone est obligatoire")
    private String numeroTelephone;
}
