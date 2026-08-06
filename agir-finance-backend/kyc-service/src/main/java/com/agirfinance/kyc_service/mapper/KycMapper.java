package com.agirfinance.kyc_service.mapper;

import com.agirfinance.kyc_service.domain.ProfilKyc;
import com.agirfinance.kyc_service.dto.ProfilKycResponseDTO;
import org.springframework.stereotype.Component;

@Component
public class KycMapper {

    public ProfilKycResponseDTO toResponseDTO(ProfilKyc profil) {
        if (profil == null) return null;

        return ProfilKycResponseDTO.builder()
                .id(profil.getId())
                .clientId(profil.getClientId())
                .nom(profil.getNom())
                .prenom(profil.getPrenom())
                .dateNaissance(profil.getDateNaissance())
                .adresse(profil.getAdresse())
                .telephone(profil.getTelephone())
                .urlCni(profil.getUrlCni())
                .urlSelfie(profil.getUrlSelfie())
                .niveauKyc(profil.getNiveauKyc())
                .statutVerification(profil.getStatutVerification())
                .dateVerification(profil.getDateVerification())
                .build();
    }
}
