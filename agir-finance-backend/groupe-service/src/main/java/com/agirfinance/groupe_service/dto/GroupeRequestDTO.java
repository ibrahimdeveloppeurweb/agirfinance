package com.agirfinance.groupe_service.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.UUID;

@Data
public class GroupeRequestDTO {

    @NotBlank(message = "Le nom du groupe est obligatoire")
    private String nom;

    @NotNull(message = "L'ID du créateur est obligatoire")
    private UUID createurId;
}
