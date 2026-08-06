package com.agirfinance.franchise_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "agent_franchise")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AgentFranchise extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "nom_boutique", nullable = false)
    private String nomBoutique;

    @Column(name = "nom_gerant", nullable = false)
    private String nomGerant;

    @Column(nullable = false, unique = true)
    private String telephone;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutAgent statut;

    @Column(nullable = false)
    private Double latitude;

    @Column(nullable = false)
    private Double longitude;

    @Column(name = "taux_commission", nullable = false)
    private BigDecimal tauxCommission;

    @Column(name = "solde_commission", nullable = false)
    private BigDecimal soldeCommission;
}
