package com.agirfinance.franchise_service.dto;

import com.agirfinance.franchise_service.domain.StatutAgent;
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
public class AgentResponseDTO {
    private UUID id;
    private String nomBoutique;
    private String nomGerant;
    private String telephone;
    private StatutAgent statut;
    private Double latitude;
    private Double longitude;
    private BigDecimal tauxCommission;
    private BigDecimal soldeCommission;
}
