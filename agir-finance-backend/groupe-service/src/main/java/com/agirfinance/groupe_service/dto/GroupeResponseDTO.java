package com.agirfinance.groupe_service.dto;

import com.agirfinance.groupe_service.domain.StatutGroupe;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GroupeResponseDTO {
    private UUID id;
    private String nom;
    private UUID createurId;
    private Integer points;
    private StatutGroupe statut;
    private LocalDateTime createdAt;
    private List<MembreDTO> membres;
}
