package com.agirfinance.contrat_service.web;

import com.agirfinance.contrat_service.dto.ContratRequestDTO;
import com.agirfinance.contrat_service.dto.ContratResponseDTO;
import com.agirfinance.contrat_service.service.ContratService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.File;
import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/contrats")
@RequiredArgsConstructor
public class ContratController {

    private final ContratService contratService;

    @PostMapping("/generer")
    public ResponseEntity<ContratResponseDTO> genererContrat(@Valid @RequestBody ContratRequestDTO request) {
        return new ResponseEntity<>(contratService.genererContrat(request), HttpStatus.CREATED);
    }

    @PostMapping("/{contratId}/signer")
    public ResponseEntity<ContratResponseDTO> signerContrat(@PathVariable UUID contratId, @RequestParam String signatureHash) {
        return ResponseEntity.ok(contratService.signerContrat(contratId, signatureHash));
    }

    @GetMapping("/client/{clientId}")
    public ResponseEntity<List<ContratResponseDTO>> getContratsClient(@PathVariable UUID clientId) {
        return ResponseEntity.ok(contratService.getContratsClient(clientId));
    }

    @GetMapping("/{contratId}/telecharger")
    public ResponseEntity<Resource> telechargerPdf(@PathVariable UUID contratId) {
        // Logique simplifiée pour télécharger le PDF
        ContratResponseDTO contrat = contratService.getContratsClient(UUID.randomUUID()).stream()
                .filter(c -> c.getId().equals(contratId))
                .findFirst()
                .orElse(null); // Idéalement faire un getById()
        
        File file = new File("/tmp/agir_contrats/CREDIT_DEMO.pdf"); // Simulé
        Resource resource = new FileSystemResource(file);
        
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"contrat.pdf\"")
                .contentType(MediaType.APPLICATION_PDF)
                .body(resource);
    }
}
