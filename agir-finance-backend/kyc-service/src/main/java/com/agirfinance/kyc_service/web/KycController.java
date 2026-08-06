package com.agirfinance.kyc_service.web;

import com.agirfinance.kyc_service.dto.KycBasiqueRequestDTO;
import com.agirfinance.kyc_service.dto.KycDocumentRequestDTO;
import com.agirfinance.kyc_service.dto.ProfilKycResponseDTO;
import com.agirfinance.kyc_service.service.KycService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/kyc")
@RequiredArgsConstructor
public class KycController {

    private final KycService kycService;

    @PostMapping("/{clientId}/basique")
    public ResponseEntity<ProfilKycResponseDTO> soumettreKycBasique(
            @PathVariable UUID clientId,
            @Valid @RequestBody KycBasiqueRequestDTO request) {
        return new ResponseEntity<>(kycService.soumettreKycBasique(clientId, request), HttpStatus.CREATED);
    }

    @PostMapping("/{clientId}/documents")
    public ResponseEntity<ProfilKycResponseDTO> soumettreDocuments(
            @PathVariable UUID clientId,
            @Valid @RequestBody KycDocumentRequestDTO request) {
        return ResponseEntity.ok(kycService.soumettreDocuments(clientId, request));
    }

    @GetMapping("/{clientId}")
    public ResponseEntity<ProfilKycResponseDTO> getProfil(@PathVariable UUID clientId) {
        return ResponseEntity.ok(kycService.getProfil(clientId));
    }
}
