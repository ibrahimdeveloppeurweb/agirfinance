package com.agirfinance.mobilemoney_service.service;

import com.agirfinance.mobilemoney_service.domain.StatutTransaction;
import com.agirfinance.mobilemoney_service.domain.TransactionMobileMoney;
import com.agirfinance.mobilemoney_service.domain.TypeOperation;
import com.agirfinance.mobilemoney_service.dto.TransactionRequestDTO;
import com.agirfinance.mobilemoney_service.dto.TransactionResponseDTO;
import com.agirfinance.mobilemoney_service.mapper.MobileMoneyMapper;
import com.agirfinance.mobilemoney_service.repository.MobileMoneyRepository;
import io.github.resilience4j.circuitbreaker.annotation.CircuitBreaker;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class MobileMoneyService {

    private final MobileMoneyRepository repository;
    private final MobileMoneyMapper mapper;

    @Transactional
    @CircuitBreaker(name = "mobileMoneyApi", fallbackMethod = "fallbackTransaction")
    public TransactionResponseDTO effectuerCashIn(TransactionRequestDTO request) {
        log.info("Initiation Cash-In (Dépôt) de {} pour le client {} via {}", request.getMontant(), request.getClientId(), request.getOperateur());
        
        TransactionMobileMoney transaction = TransactionMobileMoney.builder()
                .clientId(request.getClientId())
                .operateur(request.getOperateur())
                .typeOperation(TypeOperation.CASH_IN)
                .montant(request.getMontant())
                .numeroTelephone(request.getNumeroTelephone())
                .statut(StatutTransaction.EN_ATTENTE)
                .build();

        transaction = repository.save(transaction);

        // --- SIMULATION API EXTERNE ---
        try {
            Thread.sleep(1000); // Simule le temps de réponse de Orange/MTN
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }

        // Simule un succès avec une ref externe générée
        transaction.setStatut(StatutTransaction.SUCCES);
        transaction.setReferenceExterne("EXT-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        
        // C'est ici qu'on appellerait (via Kafka/RabbitMQ) le compte-service pour créditer le solde interne.
        log.info("Cash-In réussi. Ref externe: {}", transaction.getReferenceExterne());

        return mapper.toResponseDTO(repository.save(transaction));
    }

    @Transactional
    @CircuitBreaker(name = "mobileMoneyApi", fallbackMethod = "fallbackTransaction")
    public TransactionResponseDTO effectuerCashOut(TransactionRequestDTO request) {
        log.info("Initiation Cash-Out (Retrait) de {} pour le client {} via {}", request.getMontant(), request.getClientId(), request.getOperateur());
        
        TransactionMobileMoney transaction = TransactionMobileMoney.builder()
                .clientId(request.getClientId())
                .operateur(request.getOperateur())
                .typeOperation(TypeOperation.CASH_OUT)
                .montant(request.getMontant())
                .numeroTelephone(request.getNumeroTelephone())
                .statut(StatutTransaction.EN_ATTENTE)
                .build();

        transaction = repository.save(transaction);

        // --- SIMULATION API EXTERNE ---
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }

        transaction.setStatut(StatutTransaction.SUCCES);
        transaction.setReferenceExterne("EXT-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        
        log.info("Cash-Out réussi. Ref externe: {}", transaction.getReferenceExterne());

        return mapper.toResponseDTO(repository.save(transaction));
    }

    // Méthode de fallback appelée si l'API externe (simulée par le circuit breaker) est indisponible
    public TransactionResponseDTO fallbackTransaction(TransactionRequestDTO request, Throwable t) {
        log.error("L'API de l'opérateur est indisponible ou a échoué: {}", t.getMessage());
        
        TransactionMobileMoney transaction = TransactionMobileMoney.builder()
                .clientId(request.getClientId())
                .operateur(request.getOperateur())
                // Type par défaut ou passé via un autre moyen
                .typeOperation(TypeOperation.CASH_IN) // Simplification pour le fallback
                .montant(request.getMontant())
                .numeroTelephone(request.getNumeroTelephone())
                .statut(StatutTransaction.ECHEC)
                .build();

        return mapper.toResponseDTO(repository.save(transaction));
    }

    public List<TransactionResponseDTO> getTransactionsClient(UUID clientId) {
        return repository.findByClientIdOrderByCreatedAtDesc(clientId).stream()
                .map(mapper::toResponseDTO)
                .collect(Collectors.toList());
    }
}
