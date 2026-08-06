package com.agirfinance.carte_service.service;

import com.agirfinance.carte_service.domain.CarteBancaire;
import com.agirfinance.carte_service.domain.StatutCarte;
import com.agirfinance.carte_service.dto.CarteRequestDTO;
import com.agirfinance.carte_service.dto.CarteResponseDTO;
import com.agirfinance.carte_service.repository.CarteRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class CarteService {

    private final CarteRepository carteRepository;

    @Transactional
    public CarteResponseDTO emettreCarte(CarteRequestDTO request) {
        log.info("Émission d'une carte {} pour le compte {}", request.getTypeCarte(), request.getCompteId());

        // Simulation d'un appel à un processeur de paiement (ex: Mastercard/Visa) pour tokenisation
        String pseudoPan = "4000 1234 5678 " + (1000 + (int)(Math.random() * 8999));
        String numeroMasque = "**** **** **** " + pseudoPan.substring(15);
        String tokenPci = UUID.randomUUID().toString(); // Représente le token sécurisé

        CarteBancaire carte = CarteBancaire.builder()
                .compteId(request.getCompteId())
                .numeroMasque(numeroMasque)
                .tokenPci(tokenPci) // On ne stocke JAMAIS le vrai numéro
                .typeCarte(request.getTypeCarte())
                .statut(StatutCarte.ACTIVE)
                .plafondMensuel(new BigDecimal("500000")) // Plafond par défaut
                .build();

        return toDTO(carteRepository.save(carte));
    }

    @Transactional
    public CarteResponseDTO bloquerCarte(UUID carteId) {
        CarteBancaire carte = carteRepository.findById(carteId)
                .orElseThrow(() -> new RuntimeException("Carte introuvable"));

        carte.setStatut(StatutCarte.BLOQUEE);
        log.info("Carte {} bloquée avec succès", carteId);

        return toDTO(carteRepository.save(carte));
    }

    public List<CarteResponseDTO> getCartesParCompte(UUID compteId) {
        return carteRepository.findByCompteId(compteId).stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    private CarteResponseDTO toDTO(CarteBancaire carte) {
        return CarteResponseDTO.builder()
                .id(carte.getId())
                .compteId(carte.getCompteId())
                .numeroMasque(carte.getNumeroMasque())
                .typeCarte(carte.getTypeCarte())
                .statut(carte.getStatut())
                .plafondMensuel(carte.getPlafondMensuel())
                .build();
    }
}
