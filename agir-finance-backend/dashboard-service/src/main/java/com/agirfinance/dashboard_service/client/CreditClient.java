package com.agirfinance.dashboard_service.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.List;
import java.util.UUID;

@FeignClient(name = "credit-service", path = "/api/credits")
public interface CreditClient {

    // On utilise l'endpoint qu'on vient de créer dans credit-service
    @GetMapping("/client/{clientId}")
    List<CreditDTO> getCreditsByClientId(@PathVariable("clientId") UUID clientId);
}
