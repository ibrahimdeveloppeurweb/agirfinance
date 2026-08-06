package com.agirfinance.contrat_service.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.Map;
import java.util.UUID;

@Data
public class ContratRequestDTO {

    @NotNull(message = "L'ID client est obligatoire")
    private UUID clientId;

    @NotBlank(message = "La référence de l'entité est obligatoire")
    private String referenceEntite; // ID du prêt

    @NotBlank(message = "Le type de contrat est obligatoire")
    private String typeContrat; // CREDIT

    // Les données à injecter dans le PDF (Nom, Montant, Taux...)
    private Map<String, String> donneesContrat;
}
