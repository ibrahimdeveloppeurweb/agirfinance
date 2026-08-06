package com.agirfinance.virement_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "virement")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Virement extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "compte_expediteur_id", nullable = false)
    private UUID compteExpediteurId;

    @Column(name = "compte_beneficiaire_id", nullable = false)
    private UUID compteBeneficiaireId;

    @Column(nullable = false)
    private BigDecimal montant;

    private String motif;

    @Column(name = "reference_transaction", nullable = false, unique = true)
    private String referenceTransaction;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutVirement statut;
}
