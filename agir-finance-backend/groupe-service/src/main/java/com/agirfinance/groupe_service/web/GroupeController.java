package com.agirfinance.groupe_service.web;

import com.agirfinance.groupe_service.dto.GroupeRequestDTO;
import com.agirfinance.groupe_service.dto.GroupeResponseDTO;
import com.agirfinance.groupe_service.service.GroupeService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/groupes")
@RequiredArgsConstructor
public class GroupeController {

    private final GroupeService groupeService;

    @PostMapping
    public ResponseEntity<GroupeResponseDTO> creerGroupe(@Valid @RequestBody GroupeRequestDTO request) {
        return new ResponseEntity<>(groupeService.creerGroupe(request), HttpStatus.CREATED);
    }

    @PostMapping("/{groupeId}/rejoindre")
    public ResponseEntity<Void> rejoindreGroupe(@PathVariable UUID groupeId, @RequestParam UUID clientId) {
        groupeService.rejoindreGroupe(groupeId, clientId);
        return ResponseEntity.ok().build();
    }

    @PutMapping("/{groupeId}/membres/{membreId}/valider")
    public ResponseEntity<Void> validerMembre(
            @PathVariable UUID groupeId,
            @PathVariable UUID membreId,
            @RequestParam boolean accepter) {
        groupeService.validerMembre(groupeId, membreId, accepter);
        return ResponseEntity.ok().build();
    }

    @GetMapping("/{id}")
    public ResponseEntity<GroupeResponseDTO> getDetailsGroupe(@PathVariable UUID id) {
        return ResponseEntity.ok(groupeService.getDetailsGroupe(id));
    }
}
