package com.agirfinance.dashboard_service.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DashboardSummaryDTO {
    private UUID clientId;
    private BigDecimal soldeTotal;
    private int nombreCreditsActifs;
    private BigDecimal montantTotalCredits;
    private boolean modeLectureSimplifiee;
    
    // We can expand this with transactions later
    // private List<TransactionDTO> dernieresTransactions;
}
