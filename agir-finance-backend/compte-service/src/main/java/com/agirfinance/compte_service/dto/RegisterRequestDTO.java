package com.agirfinance.compte_service.dto;

import com.agirfinance.compte_service.domain.NiveauKyc;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class RegisterRequestDTO {

    @NotBlank(message = "Le nom est obligatoire")
    private String nom;

    @NotBlank(message = "Le prénom est obligatoire")
    private String prenom;

    @NotBlank(message = "Le numéro de téléphone est obligatoire")
    private String telephone;

    @NotBlank(message = "Le code PIN est obligatoire")
    private String codePin;

    @NotNull(message = "Le niveau KYC est obligatoire")
    private NiveauKyc niveauKyc;
}
