package com.agirfinance.compte_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "client")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Client extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(nullable = false, length = 100)
    private String nom;

    @Column(nullable = false, length = 100)
    private String prenom;

    @Column(nullable = false, length = 20, unique = true)
    private String telephone;

    @Column(name = "code_pin", nullable = false)
    private String codePin;

    @Enumerated(EnumType.STRING)
    @Column(name = "niveau_kyc", nullable = false)
    private NiveauKyc niveauKyc;
}
