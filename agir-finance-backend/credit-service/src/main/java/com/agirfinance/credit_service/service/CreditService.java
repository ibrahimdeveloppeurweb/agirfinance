package com.agirfinance.credit_service.service;

import com.agirfinance.credit_service.dto.CreditRequestDTO;
import com.agirfinance.credit_service.dto.CreditResponseDTO;
import com.agirfinance.credit_service.dto.EcheancierResponseDTO;

import java.util.List;
import java.util.UUID;

public interface CreditService {
    CreditResponseDTO createCredit(CreditRequestDTO requestDTO);
    CreditResponseDTO getCreditById(UUID id);
    List<CreditResponseDTO> getCreditsByClientId(UUID clientId);
    List<EcheancierResponseDTO> getEcheancierByCreditId(UUID creditId);
}
