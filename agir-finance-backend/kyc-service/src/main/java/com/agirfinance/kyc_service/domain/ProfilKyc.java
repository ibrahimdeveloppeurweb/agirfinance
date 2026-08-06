package com.agirfinance.kyc_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "profil_kyc")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ProfilKyc extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "client_id", nullable = false, unique = true)
    private UUID clientId;

    // Données basiques (Tier 1)
    private String nom;
    private String prenom;
    
    @Column(name = "date_naissance")
    private LocalDate dateNaissance;
    
    private String adresse;
    private String telephone;

    // Documents (Tier 2)
    @Column(name = "url_cni")
    private String urlCni;
    
    @Column(name = "url_selfie")
    private String urlSelfie;

    @Enumerated(EnumType.STRING)
    @Column(name = "niveau_kyc", nullable = false)
    private NiveauKyc niveauKyc;

    @Enumerated(EnumType.STRING)
    @Column(name = "statut_verification", nullable = false)
    private StatutVerification statutVerification;

    @Column(name = "date_verification")
    private LocalDateTime dateVerification;
}
