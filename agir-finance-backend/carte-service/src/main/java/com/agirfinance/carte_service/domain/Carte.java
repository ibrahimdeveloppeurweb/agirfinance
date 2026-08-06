package com.agirfinance.carte_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "carte")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Carte extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "compte_id", nullable = false)
    private UUID compteId;

    @Enumerated(EnumType.STRING)
    @Column(name = "type_carte", nullable = false)
    private TypeCarte typeCarte;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutCarte statut;

    @Column(name = "token_pci", nullable = false)
    private String tokenPci;

    @Column(name = "plafond_mensuel", nullable = false)
    private BigDecimal plafondMensuel;

    @Column(name = "cumul_depenses_mensuelles")
    private BigDecimal cumulDepensesMensuelles;

    @Column(name = "date_expiration", nullable = false)
    private LocalDate dateExpiration;

}
