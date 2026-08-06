package com.agirfinance.carte_service.config;

import org.springframework.amqp.core.TopicExchange;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RabbitMQConfig {

    public static final String EXCHANGE_NAME = "agir.cartes.exchange";

    @Bean
    public TopicExchange carteExchange() {
        return new TopicExchange(EXCHANGE_NAME);
    }
}
