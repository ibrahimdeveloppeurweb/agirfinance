package com.agirfinance.contrat_service.config;

import org.springframework.amqp.core.TopicExchange;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RabbitMQConfig {

    public static final String EXCHANGE_NAME = "agir.contrats.exchange";

    @Bean
    public TopicExchange contratExchange() {
        return new TopicExchange(EXCHANGE_NAME);
    }
}
