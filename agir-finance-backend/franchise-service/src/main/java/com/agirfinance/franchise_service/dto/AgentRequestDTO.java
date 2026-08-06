package com.agirfinance.franchise_service.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class AgentRequestDTO {

    @NotBlank(message = "Le nom de la boutique est obligatoire")
    private String nomBoutique;

    @NotBlank(message = "Le nom du gérant est obligatoire")
    private String nomGerant;

    @NotBlank(message = "Le numéro de téléphone est obligatoire")
    private String telephone;

    @NotNull(message = "La latitude est obligatoire")
    private Double latitude;

    @NotNull(message = "La longitude est obligatoire")
    private Double longitude;
}
