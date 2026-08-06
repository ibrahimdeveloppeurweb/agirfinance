package com.agirfinance.contrat_service.dto;

import com.agirfinance.contrat_service.domain.StatutContrat;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ContratResponseDTO {
    private UUID id;
    private UUID clientId;
    private String typeContrat;
    private String cheminFichierPdf;
    private StatutContrat statut;
    private LocalDateTime createdAt;
}
