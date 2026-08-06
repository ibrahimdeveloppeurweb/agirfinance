package com.agirfinance.communaute_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "caution_morale")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CautionMorale extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "emprunteur_id", nullable = false)
    private UUID emprunteurId; // Le client qui demande le prêt

    @Column(name = "garant_id", nullable = false)
    private UUID garantId; // Le client (ex: pasteur, chef, pair) qui se porte garant

    @Column(name = "demande_credit_id", nullable = false)
    private UUID demandeCreditId;

    @Column(name = "montant_garanti", nullable = false)
    private BigDecimal montantGaranti;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutCaution statut;

    private String commentaireGarant;
}
