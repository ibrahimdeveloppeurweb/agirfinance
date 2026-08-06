package com.agirfinance.dashboard_service.client;

import lombok.Data;

import java.math.BigDecimal;
import java.util.UUID;

@Data
public class CreditDTO {
    private UUID id;
    private BigDecimal montant;
    private String statut;
}
