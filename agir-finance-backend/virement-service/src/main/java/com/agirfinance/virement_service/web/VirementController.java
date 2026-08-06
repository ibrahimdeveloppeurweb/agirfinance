package com.agirfinance.virement_service.web;

import com.agirfinance.virement_service.dto.VirementRequestDTO;
import com.agirfinance.virement_service.dto.VirementResponseDTO;
import com.agirfinance.virement_service.service.VirementService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/virements")
@RequiredArgsConstructor
public class VirementController {

    private final VirementService virementService;

    @PostMapping
    public ResponseEntity<VirementResponseDTO> initierVirement(@Valid @RequestBody VirementRequestDTO request) {
        return new ResponseEntity<>(virementService.initierVirement(request), HttpStatus.CREATED);
    }

    @GetMapping("/compte/{compteId}")
    public ResponseEntity<List<VirementResponseDTO>> getHistoriqueCompte(@PathVariable UUID compteId) {
        return ResponseEntity.ok(virementService.getHistoriqueCompte(compteId));
    }

    @GetMapping("/{referenceTransaction}")
    public ResponseEntity<VirementResponseDTO> getRecuVirement(@PathVariable String referenceTransaction) {
        return ResponseEntity.ok(virementService.getRecuByReference(referenceTransaction));
    }
}
