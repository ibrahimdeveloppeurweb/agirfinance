package com.agirfinance.franchise_service.web;

import com.agirfinance.franchise_service.dto.AgentRequestDTO;
import com.agirfinance.franchise_service.dto.AgentResponseDTO;
import com.agirfinance.franchise_service.service.AgentService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/agents")
@RequiredArgsConstructor
public class AgentController {

    private final AgentService agentService;

    @PostMapping
    public ResponseEntity<AgentResponseDTO> onboardAgent(@Valid @RequestBody AgentRequestDTO requestDTO) {
        AgentResponseDTO response = agentService.onboardAgent(requestDTO);
        return new ResponseEntity<>(response, HttpStatus.CREATED);
    }

    @PutMapping("/{id}/approuver")
    public ResponseEntity<AgentResponseDTO> approuverAgent(@PathVariable UUID id) {
        return ResponseEntity.ok(agentService.approuverAgent(id));
    }

    @GetMapping("/proches")
    public ResponseEntity<List<AgentResponseDTO>> getAgentsProches(
            @RequestParam(required = false) Double latitude,
            @RequestParam(required = false) Double longitude) {
        return ResponseEntity.ok(agentService.getAgentsProches(latitude, longitude));
    }
}
