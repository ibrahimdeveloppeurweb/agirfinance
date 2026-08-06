package com.agirfinance.credit_service.web;

import com.agirfinance.credit_service.dto.CreditRequestDTO;
import com.agirfinance.credit_service.dto.CreditResponseDTO;
import com.agirfinance.credit_service.dto.EcheancierResponseDTO;
import com.agirfinance.credit_service.service.CreditService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/credits")
@RequiredArgsConstructor
public class CreditController {

    private final CreditService creditService;

    @PostMapping
    public ResponseEntity<CreditResponseDTO> createCredit(@Valid @RequestBody CreditRequestDTO requestDTO) {
        CreditResponseDTO response = creditService.createCredit(requestDTO);
        return new ResponseEntity<>(response, HttpStatus.CREATED);
    }

    @GetMapping("/{id}")
    public ResponseEntity<CreditResponseDTO> getCreditById(@PathVariable UUID id) {
        return ResponseEntity.ok(creditService.getCreditById(id));
    }

    @GetMapping("/client/{clientId}")
    public ResponseEntity<List<CreditResponseDTO>> getCreditsByClientId(@PathVariable UUID clientId) {
        return ResponseEntity.ok(creditService.getCreditsByClientId(clientId));
    }

    @GetMapping("/{id}/echeancier")
    public ResponseEntity<List<EcheancierResponseDTO>> getEcheancierByCreditId(@PathVariable UUID id) {
        return ResponseEntity.ok(creditService.getEcheancierByCreditId(id));
    }
}
