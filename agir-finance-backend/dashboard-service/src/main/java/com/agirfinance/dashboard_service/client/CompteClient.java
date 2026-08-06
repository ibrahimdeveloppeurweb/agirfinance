package com.agirfinance.dashboard_service.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.math.BigDecimal;
import java.util.UUID;

@FeignClient(name = "compte-service", path = "/api/comptes")
public interface CompteClient {

    // On suppose que compte-service a un endpoint pour obtenir le solde total d'un client
    @GetMapping("/client/{clientId}/solde")
    BigDecimal getSoldeTotalClient(@PathVariable("clientId") UUID clientId);
}
