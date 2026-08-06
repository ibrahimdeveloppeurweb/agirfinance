package com.agirfinance.tarification_service.web;

import com.agirfinance.tarification_service.domain.RegleTarification;
import com.agirfinance.tarification_service.domain.TypeOperation;
import com.agirfinance.tarification_service.dto.SimulationRequestDTO;
import com.agirfinance.tarification_service.dto.SimulationResponseDTO;
import com.agirfinance.tarification_service.repository.TarificationRepository;
import com.agirfinance.tarification_service.service.TarificationService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.List;

@RestController
@RequestMapping("/api/tarification")
@RequiredArgsConstructor
public class TarificationController {

    private final TarificationService tarificationService;
    private final TarificationRepository repository;

    @PostMapping("/simuler")
    public ResponseEntity<SimulationResponseDTO> simulerFrais(@Valid @RequestBody SimulationRequestDTO request) {
        return ResponseEntity.ok(tarificationService.simulerFrais(request));
    }

    @GetMapping("/penalite")
    public ResponseEntity<SimulationResponseDTO> simulerPenalite(
            @RequestParam BigDecimal montant,
            @RequestParam int joursRetard) {
        
        SimulationRequestDTO request = new SimulationRequestDTO();
        request.setTypeOperation(TypeOperation.PENALITE_RETARD);
        request.setMontantInitial(montant);
        request.setJoursRetard(joursRetard);

        return ResponseEntity.ok(tarificationService.simulerFrais(request));
    }

    // Endpoint pour le back-office afin de consulter les règles actives
    @GetMapping("/regles")
    public ResponseEntity<List<RegleTarification>> getToutesLesRegles() {
        return ResponseEntity.ok(repository.findAll());
    }
}
