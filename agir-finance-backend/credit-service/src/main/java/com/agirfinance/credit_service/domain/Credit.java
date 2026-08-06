package com.agirfinance.credit_service.domain;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

import com.agirfinance.common_lib.audit.AuditableEntity;

@Entity
@Table(name = "credit")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Credit extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "client_id", nullable = false)
    private UUID clientId;

    @Column(nullable = false)
    private BigDecimal montant;

    @Column(name = "duree_mois", nullable = false)
    private Integer dureeMois;

    @Column(nullable = false)
    private BigDecimal taux;

    @Enumerated(EnumType.STRING)
    @Column(name = "type_credit", nullable = false)
    private TypeCredit typeCredit;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutCredit statut;

    @CreationTimestamp
    @Column(name = "date_demande", nullable = false, updatable = false)
    private LocalDateTime dateDemande;
}
