package com.agirfinance.compte_service.web;

import com.agirfinance.compte_service.dto.CompteResponseDTO;
import com.agirfinance.compte_service.dto.OperationRequestDTO;
import com.agirfinance.compte_service.service.CompteService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/comptes")
@RequiredArgsConstructor
public class CompteController {

    private final CompteService compteService;

    @PostMapping("/{clientId}")
    public ResponseEntity<CompteResponseDTO> creerCompte(@PathVariable UUID clientId) {
        return new ResponseEntity<>(compteService.creerCompte(clientId), HttpStatus.CREATED);
    }

    @GetMapping("/client/{clientId}")
    public ResponseEntity<CompteResponseDTO> getCompteByClientId(@PathVariable UUID clientId) {
        return ResponseEntity.ok(compteService.getCompteByClientId(clientId));
    }

    @PostMapping("/{numeroCompte}/crediter")
    public ResponseEntity<Void> crediter(@PathVariable String numeroCompte, @Valid @RequestBody OperationRequestDTO request) {
        compteService.crediter(numeroCompte, request);
        return ResponseEntity.ok().build();
    }

    @PostMapping("/{numeroCompte}/debiter")
    public ResponseEntity<Void> debiter(@PathVariable String numeroCompte, @Valid @RequestBody OperationRequestDTO request) {
        compteService.debiter(numeroCompte, request);
        return ResponseEntity.ok().build();
    }
}
