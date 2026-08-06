package com.agirfinance.notification_service.web;

import com.agirfinance.notification_service.domain.Notification;
import com.agirfinance.notification_service.dto.NotificationRequestDTO;
import com.agirfinance.notification_service.service.NotificationService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/notifications")
@RequiredArgsConstructor
public class NotificationController {

    private final NotificationService notificationService;

    // Endpoint pour déclencher manuellement une notification (ex: depuis le back-office)
    @PostMapping
    public ResponseEntity<Void> envoyerNotificationDirecte(@Valid @RequestBody NotificationRequestDTO request) {
        notificationService.traiterNotification(request);
        return ResponseEntity.ok().build();
    }

    // Historique pour un client
    @GetMapping("/{clientId}")
    public ResponseEntity<List<Notification>> getHistoriqueClient(@PathVariable UUID clientId) {
        return ResponseEntity.ok(notificationService.getHistoriqueClient(clientId));
    }
}
