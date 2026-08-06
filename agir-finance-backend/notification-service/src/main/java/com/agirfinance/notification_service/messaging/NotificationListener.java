package com.agirfinance.notification_service.messaging;

import com.agirfinance.notification_service.config.RabbitMQConfig;
import com.agirfinance.notification_service.dto.NotificationRequestDTO;
import com.agirfinance.notification_service.service.NotificationService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
@Slf4j
public class NotificationListener {

    private final NotificationService notificationService;

    @RabbitListener(queues = RabbitMQConfig.QUEUE_NOTIFICATIONS)
    public void recevoirNotification(NotificationRequestDTO request) {
        log.info("Message reçu depuis RabbitMQ pour le client {}", request.getClientId());
        notificationService.traiterNotification(request);
    }
}
