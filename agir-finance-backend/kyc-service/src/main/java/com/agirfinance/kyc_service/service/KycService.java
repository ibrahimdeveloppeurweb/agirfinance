package com.agirfinance.kyc_service.service;

import com.agirfinance.kyc_service.domain.NiveauKyc;
import com.agirfinance.kyc_service.domain.ProfilKyc;
import com.agirfinance.kyc_service.domain.StatutVerification;
import com.agirfinance.kyc_service.dto.KycBasiqueRequestDTO;
import com.agirfinance.kyc_service.dto.KycDocumentRequestDTO;
import com.agirfinance.kyc_service.dto.ProfilKycResponseDTO;
import com.agirfinance.kyc_service.mapper.KycMapper;
import com.agirfinance.kyc_service.repository.KycRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class KycService {

    private final KycRepository kycRepository;
    private final KycMapper kycMapper;

    @Transactional
    public ProfilKycResponseDTO soumettreKycBasique(UUID clientId, KycBasiqueRequestDTO request) {
        log.info("Soumission KYC basique pour le client: {}", clientId);

        if (kycRepository.findByClientId(clientId).isPresent()) {
            throw new RuntimeException("Un profil KYC existe déjà pour ce client.");
        }

        ProfilKyc profil = ProfilKyc.builder()
                .clientId(clientId)
                .nom(request.getNom())
                .prenom(request.getPrenom())
                .dateNaissance(request.getDateNaissance())
                .adresse(request.getAdresse())
                .telephone(request.getTelephone())
                .niveauKyc(NiveauKyc.TIER_1) // L'utilisateur a rempli ses données, on le passe en TIER 1
                .statutVerification(StatutVerification.VALIDE) // Validation automatique des données basiques
                .build();

        return kycMapper.toResponseDTO(kycRepository.save(profil));
    }

    @Transactional
    public ProfilKycResponseDTO soumettreDocuments(UUID clientId, KycDocumentRequestDTO request) {
        log.info("Soumission KYC documents pour le client: {}", clientId);

        ProfilKyc profil = kycRepository.findByClientId(clientId)
                .orElseThrow(() -> new RuntimeException("Profil KYC introuvable. Veuillez d'abord soumettre le KYC basique."));

        profil.setUrlCni(request.getUrlCni());
        profil.setUrlSelfie(request.getUrlSelfie());
        
        // Simuler un système d'OCR et de biométrie qui validerait instantanément pour la V1
        log.info("Simulation OCR & Biométrie en cours...");
        boolean ocrValide = true; // Simulé
        
        if (ocrValide) {
            profil.setNiveauKyc(NiveauKyc.TIER_2);
            profil.setStatutVerification(StatutVerification.VALIDE);
            profil.setDateVerification(LocalDateTime.now());
            log.info("Vérification réussie. Client {} passé au niveau TIER_2", clientId);
        } else {
            profil.setStatutVerification(StatutVerification.REJETE);
            log.info("Vérification échouée. Client {} rejeté", clientId);
        }

        return kycMapper.toResponseDTO(kycRepository.save(profil));
    }

    public ProfilKycResponseDTO getProfil(UUID clientId) {
        ProfilKyc profil = kycRepository.findByClientId(clientId)
                .orElseThrow(() -> new RuntimeException("Profil KYC introuvable pour ce client."));
        return kycMapper.toResponseDTO(profil);
    }
}
