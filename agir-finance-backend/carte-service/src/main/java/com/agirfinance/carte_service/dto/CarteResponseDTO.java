package com.agirfinance.carte_service.dto;

import com.agirfinance.carte_service.domain.StatutCarte;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CarteResponseDTO {
    private UUID id;
    private UUID compteId;
    private String numeroMasque;
    private String typeCarte;
    private StatutCarte statut;
    private BigDecimal plafondMensuel;
}
