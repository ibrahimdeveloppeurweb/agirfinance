package com.agirfinance.compte_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "compte")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Compte extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "client_id", nullable = false, unique = true)
    private UUID clientId;

    @Column(name = "numero_compte", nullable = false, unique = true)
    private String numeroCompte;

    @Column(nullable = false)
    private BigDecimal solde;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutCompte statut;

    @Enumerated(EnumType.STRING)
    @Column(name = "niveau_tier", nullable = false)
    private NiveauTier niveauTier;
}
