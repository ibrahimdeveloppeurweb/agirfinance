package com.agirfinance.groupe_service.dto;

import com.agirfinance.groupe_service.domain.RoleMembre;
import com.agirfinance.groupe_service.domain.StatutMembre;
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
public class MembreDTO {
    private UUID id;
    private UUID clientId;
    private StatutMembre statut;
    private RoleMembre role;
    private LocalDateTime joinedAt;
}
