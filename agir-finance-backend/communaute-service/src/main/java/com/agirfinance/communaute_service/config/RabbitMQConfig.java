package com.agirfinance.communaute_service.config;

import org.springframework.amqp.core.TopicExchange;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RabbitMQConfig {

    public static final String EXCHANGE_NAME = "agir.communaute.exchange";
    public static final String CREDIT_EXCHANGE_NAME = "agir.credit.exchange";

    @Bean
    public TopicExchange communauteExchange() {
        return new TopicExchange(EXCHANGE_NAME);
    }
}
