package com.agirfinance.compte_service.config;

import org.springframework.amqp.core.TopicExchange;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RabbitMQConfig {

    public static final String EXCHANGE_NAME = "agir.comptes.exchange";

    @Bean
    public TopicExchange compteExchange() {
        return new TopicExchange(EXCHANGE_NAME);
    }
}
