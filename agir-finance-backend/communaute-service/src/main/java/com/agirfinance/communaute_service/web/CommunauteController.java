package com.agirfinance.communaute_service.web;

import com.agirfinance.communaute_service.dto.CautionRequestDTO;
import com.agirfinance.communaute_service.dto.CautionResponseDTO;
import com.agirfinance.communaute_service.service.CommunauteService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/communaute/cautions")
@RequiredArgsConstructor
public class CommunauteController {

    private final CommunauteService communauteService;

    @PostMapping("/demander")
    public ResponseEntity<CautionResponseDTO> demanderCaution(@Valid @RequestBody CautionRequestDTO request) {
        return new ResponseEntity<>(communauteService.demanderCaution(request), HttpStatus.CREATED);
    }

    @PostMapping("/{cautionId}/valider")
    public ResponseEntity<CautionResponseDTO> validerCaution(@PathVariable UUID cautionId, @RequestParam(required = false) String commentaire) {
        return ResponseEntity.ok(communauteService.validerCaution(cautionId, commentaire));
    }

    @PostMapping("/{cautionId}/refuser")
    public ResponseEntity<CautionResponseDTO> refuserCaution(@PathVariable UUID cautionId, @RequestParam(required = false) String motif) {
        return ResponseEntity.ok(communauteService.refuserCaution(cautionId, motif));
    }

    @GetMapping("/garant/{garantId}")
    public ResponseEntity<List<CautionResponseDTO>> getCautionsPourGarant(@PathVariable UUID garantId) {
        return ResponseEntity.ok(communauteService.getDemandesPourGarant(garantId));
    }
}
