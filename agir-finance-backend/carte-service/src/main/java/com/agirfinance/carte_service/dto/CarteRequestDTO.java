package com.agirfinance.carte_service.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.UUID;

@Data
public class CarteRequestDTO {

    @NotNull(message = "L'ID du compte est obligatoire")
    private UUID compteId;

    @NotBlank(message = "Le type de carte est obligatoire")
    private String typeCarte; // PHYSIQUE ou VIRTUELLE
}
