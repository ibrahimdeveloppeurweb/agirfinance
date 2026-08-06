package com.agirfinance.dashboard_service.web;

import com.agirfinance.dashboard_service.domain.DashboardPreferences;
import com.agirfinance.dashboard_service.dto.DashboardSummaryDTO;
import com.agirfinance.dashboard_service.dto.PreferencesRequestDTO;
import com.agirfinance.dashboard_service.service.DashboardService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/dashboard")
@RequiredArgsConstructor
public class DashboardController {

    private final DashboardService dashboardService;

    @GetMapping("/{clientId}")
    public ResponseEntity<DashboardSummaryDTO> getDashboardSummary(@PathVariable UUID clientId) {
        return ResponseEntity.ok(dashboardService.getDashboardSummary(clientId));
    }

    @PutMapping("/{clientId}/preferences")
    public ResponseEntity<DashboardPreferences> updatePreferences(
            @PathVariable UUID clientId,
            @RequestBody PreferencesRequestDTO requestDTO) {
        return ResponseEntity.ok(dashboardService.updatePreferences(clientId, requestDTO));
    }
}
