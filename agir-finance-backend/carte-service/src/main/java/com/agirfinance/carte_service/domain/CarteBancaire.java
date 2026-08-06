package com.agirfinance.carte_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "carte_bancaire")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CarteBancaire extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "compte_id", nullable = false)
    private UUID compteId;

    @Column(name = "numero_masque", nullable = false)
    private String numeroMasque; // Ex: **** **** **** 1234

    @Column(name = "token_pci", nullable = false, unique = true)
    private String tokenPci; // Jeton sécurisé remplaçant le PAN

    @Column(name = "type_carte", nullable = false)
    private String typeCarte; // PHYSIQUE ou VIRTUELLE

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutCarte statut;

    @Column(name = "plafond_mensuel")
    private BigDecimal plafondMensuel;
}
