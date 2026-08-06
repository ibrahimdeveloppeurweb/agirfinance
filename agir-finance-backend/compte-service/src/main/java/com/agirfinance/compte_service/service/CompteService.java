package com.agirfinance.compte_service.service;

import com.agirfinance.compte_service.domain.*;
import com.agirfinance.compte_service.dto.CompteResponseDTO;
import com.agirfinance.compte_service.dto.OperationRequestDTO;
import com.agirfinance.compte_service.repository.CompteRepository;
import com.agirfinance.compte_service.repository.TransactionCompteRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.Random;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class CompteService {

    private final CompteRepository compteRepository;
    private final TransactionCompteRepository transactionCompteRepository;

    @Transactional
    public CompteResponseDTO creerCompte(UUID clientId) {
        log.info("Création d'un nouveau compte pour le client {}", clientId);
        
        if (compteRepository.findByClientId(clientId).isPresent()) {
            throw new RuntimeException("Ce client possède déjà un compte.");
        }

        String numCompte = "AGIR-" + (100000 + new Random().nextInt(900000)); // AGIR-123456

        Compte compte = Compte.builder()
                .clientId(clientId)
                .numeroCompte(numCompte)
                .solde(BigDecimal.ZERO)
                .statut(StatutCompte.ACTIF)
                .niveauTier(NiveauTier.TIER_1) // Par défaut. Un événement KYC devrait pouvoir le monter.
                .build();

        compte = compteRepository.save(compte);
        return toDTO(compte);
    }

    @Transactional
    public void crediter(String numeroCompte, OperationRequestDTO request) {
        log.info("Crédit de {} sur le compte {}", request.getMontant(), numeroCompte);
        
        Compte compte = compteRepository.findByNumeroCompte(numeroCompte)
                .orElseThrow(() -> new RuntimeException("Compte introuvable"));

        if (compte.getStatut() != StatutCompte.ACTIF) {
            throw new RuntimeException("Impossible d'opérer sur un compte inactif.");
        }

        // Limite basique pour Tier 1 (ex: Max 500,000 sur le compte)
        if (compte.getNiveauTier() == NiveauTier.TIER_1) {
            BigDecimal nouveauSolde = compte.getSolde().add(request.getMontant());
            if (nouveauSolde.compareTo(new BigDecimal("500000")) > 0) {
                throw new RuntimeException("Limite de dépôt atteinte pour un compte Tier 1. Veuillez valider votre KYC.");
            }
        }

        compte.setSolde(compte.getSolde().add(request.getMontant()));
        compteRepository.save(compte);

        enregistrerTransaction(compte, TypeTransactionCompte.CREDIT, request.getMontant(), request.getMotif(), request.getReferenceOperation());
    }

    @Transactional
    public void debiter(String numeroCompte, OperationRequestDTO request) {
        log.info("Débit de {} sur le compte {}", request.getMontant(), numeroCompte);
        
        Compte compte = compteRepository.findByNumeroCompte(numeroCompte)
                .orElseThrow(() -> new RuntimeException("Compte introuvable"));

        if (compte.getStatut() != StatutCompte.ACTIF) {
            throw new RuntimeException("Impossible d'opérer sur un compte inactif.");
        }

        if (compte.getSolde().compareTo(request.getMontant()) < 0) {
            throw new RuntimeException("Solde insuffisant.");
        }

        compte.setSolde(compte.getSolde().subtract(request.getMontant()));
        compteRepository.save(compte);

        enregistrerTransaction(compte, TypeTransactionCompte.DEBIT, request.getMontant(), request.getMotif(), request.getReferenceOperation());
    }

    private void enregistrerTransaction(Compte compte, TypeTransactionCompte type, BigDecimal montant, String motif, String refExt) {
        TransactionCompte trx = TransactionCompte.builder()
                .compte(compte)
                .typeTransaction(type)
                .montant(montant)
                .motif(motif)
                .referenceOperation(refExt)
                .build();
        transactionCompteRepository.save(trx);
    }

    public CompteResponseDTO getCompteByClientId(UUID clientId) {
        Compte compte = compteRepository.findByClientId(clientId)
                .orElseThrow(() -> new RuntimeException("Compte introuvable pour ce client"));
        return toDTO(compte);
    }

    private CompteResponseDTO toDTO(Compte compte) {
        return CompteResponseDTO.builder()
                .id(compte.getId())
                .clientId(compte.getClientId())
                .numeroCompte(compte.getNumeroCompte())
                .solde(compte.getSolde())
                .statut(compte.getStatut())
                .niveauTier(compte.getNiveauTier())
                .build();
    }
}
