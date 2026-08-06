package com.agirfinance.carte_service.web;

import com.agirfinance.carte_service.dto.CarteRequestDTO;
import com.agirfinance.carte_service.dto.CarteResponseDTO;
import com.agirfinance.carte_service.service.CarteService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/cartes")
@RequiredArgsConstructor
public class CarteController {

    private final CarteService carteService;

    @PostMapping("/emettre")
    public ResponseEntity<CarteResponseDTO> emettreCarte(@Valid @RequestBody CarteRequestDTO request) {
        return new ResponseEntity<>(carteService.emettreCarte(request), HttpStatus.CREATED);
    }

    @PostMapping("/{carteId}/bloquer")
    public ResponseEntity<CarteResponseDTO> bloquerCarte(@PathVariable UUID carteId) {
        return ResponseEntity.ok(carteService.bloquerCarte(carteId));
    }

    @GetMapping("/compte/{compteId}")
    public ResponseEntity<List<CarteResponseDTO>> getCartesCompte(@PathVariable UUID compteId) {
        return ResponseEntity.ok(carteService.getCartesParCompte(compteId));
    }
}
