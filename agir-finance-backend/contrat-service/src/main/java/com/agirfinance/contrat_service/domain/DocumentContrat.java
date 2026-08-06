package com.agirfinance.contrat_service.domain;

import jakarta.persistence.*;
import com.agirfinance.common_lib.audit.AuditableEntity;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "document_contrat")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DocumentContrat extends AuditableEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "client_id", nullable = false)
    private UUID clientId;

    @Column(name = "reference_entite", nullable = false)
    private String referenceEntite; // Ex: ID du Crédit, ou ID du Compte

    @Column(name = "type_contrat", nullable = false)
    private String typeContrat; // CREDIT, OUVERTURE_COMPTE

    @Column(name = "chemin_fichier_pdf")
    private String cheminFichierPdf; // Lien S3 ou chemin local

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutContrat statut;

    @Column(name = "signature_numerique")
    private String signatureNumerique; // Hash de signature électronique
}
