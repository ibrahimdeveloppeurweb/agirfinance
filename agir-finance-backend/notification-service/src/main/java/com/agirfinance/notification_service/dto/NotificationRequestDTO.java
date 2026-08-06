package com.agirfinance.notification_service.dto;

import com.agirfinance.notification_service.domain.TypeCanal;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.UUID;

@Data
public class NotificationRequestDTO {

    @NotNull(message = "L'ID client est obligatoire")
    private UUID clientId;

    @NotBlank(message = "Le message est obligatoire")
    private String message;

    @NotNull(message = "Le type de canal est obligatoire")
    private TypeCanal typeCanal;

    private String langueLocale; // Optionnel, pour le canal VOCAL
}
