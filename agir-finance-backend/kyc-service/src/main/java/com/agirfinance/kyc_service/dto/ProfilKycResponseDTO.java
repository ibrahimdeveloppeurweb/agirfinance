package com.agirfinance.kyc_service.dto;

import com.agirfinance.kyc_service.domain.NiveauKyc;
import com.agirfinance.kyc_service.domain.StatutVerification;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ProfilKycResponseDTO {
    private UUID id;
    private UUID clientId;
    private String nom;
    private String prenom;
    private LocalDate dateNaissance;
    private String adresse;
    private String telephone;
    private String urlCni;
    private String urlSelfie;
    private NiveauKyc niveauKyc;
    private StatutVerification statutVerification;
    private LocalDateTime dateVerification;
}
