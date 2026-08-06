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
@Table(name = "compte_bancaire")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CompteBancaire extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "client_id", nullable = false)
    private Client client;

    @Column(name = "numero_compte", nullable = false, unique = true, length = 50)
    private String numeroCompte;

    @Column(nullable = false)
    private BigDecimal solde;

    @Enumerated(EnumType.STRING)
    @Column(name = "type_compte", nullable = false)
    private TypeCompte typeCompte;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutCompte statut;
}
