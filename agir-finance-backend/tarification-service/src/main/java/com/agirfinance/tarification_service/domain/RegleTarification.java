package com.agirfinance.tarification_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;

import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "regle_tarification")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RegleTarification extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Enumerated(EnumType.STRING)
    @Column(name = "type_operation", nullable = false, unique = true)
    private TypeOperation typeOperation;

    @Column(name = "montant_fixe", nullable = false)
    private BigDecimal montantFixe;

    @Column(nullable = false)
    private BigDecimal pourcentage; // ex: 0.01 pour 1%

    @Column(name = "plafond_max")
    private BigDecimal plafondMax; // Montant maximum que les frais ne peuvent pas dépasser

    private String description;
}
