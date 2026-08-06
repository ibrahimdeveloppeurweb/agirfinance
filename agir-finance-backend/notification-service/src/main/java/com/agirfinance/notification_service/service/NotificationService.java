package com.agirfinance.notification_service.service;

import com.agirfinance.notification_service.domain.Notification;
import com.agirfinance.notification_service.domain.StatutNotification;
import com.agirfinance.notification_service.domain.TypeCanal;
import com.agirfinance.notification_service.dto.NotificationRequestDTO;
import com.agirfinance.notification_service.repository.NotificationRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class NotificationService {

    private final NotificationRepository notificationRepository;

    @Transactional
    public void traiterNotification(NotificationRequestDTO request) {
        log.info("Traitement de la notification pour le client {} via {}", request.getClientId(), request.getTypeCanal());

        Notification notification = Notification.builder()
                .clientId(request.getClientId())
                .message(request.getMessage())
                .typeCanal(request.getTypeCanal())
                .langueLocale(request.getLangueLocale())
                .statut(StatutNotification.EN_ATTENTE)
                .build();

        notification = notificationRepository.save(notification);

        // Simulation de l'envoi
        try {
            // Simule l'appel à une API tierce (Twilio, Africa's Talking)
            Thread.sleep(500); 

            if (request.getTypeCanal() == TypeCanal.VOCAL) {
                log.info("Appel vocal généré en {} : {}", request.getLangueLocale(), request.getMessage());
            } else {
                log.info("Message envoyé via {} : {}", request.getTypeCanal(), request.getMessage());
            }

            notification.setStatut(StatutNotification.ENVOYE);
            
        } catch (Exception e) {
            log.error("Échec de l'envoi de la notification", e);
            notification.setStatut(StatutNotification.ECHEC);
        }

        notificationRepository.save(notification);
    }

    public List<Notification> getHistoriqueClient(UUID clientId) {
        return notificationRepository.findByClientIdOrderByCreatedAtDesc(clientId);
    }
}
