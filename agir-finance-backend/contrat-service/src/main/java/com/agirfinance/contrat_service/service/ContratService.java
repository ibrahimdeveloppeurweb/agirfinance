package com.agirfinance.contrat_service.service;

import com.agirfinance.contrat_service.domain.DocumentContrat;
import com.agirfinance.contrat_service.domain.StatutContrat;
import com.agirfinance.contrat_service.dto.ContratRequestDTO;
import com.agirfinance.contrat_service.dto.ContratResponseDTO;
import com.agirfinance.contrat_service.repository.ContratRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.PDPageContentStream;
import org.apache.pdfbox.pdmodel.font.PDType1Font;
import org.apache.pdfbox.pdmodel.font.Standard14Fonts;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class ContratService {

    private final ContratRepository contratRepository;
    private final String DOSSIER_CONTRATS = "/tmp/agir_contrats/";

    @Transactional
    public ContratResponseDTO genererContrat(ContratRequestDTO request) {
        log.info("Génération du contrat {} pour le client {}", request.getTypeContrat(), request.getClientId());

        // Créer le dossier s'il n'existe pas
        File dir = new File(DOSSIER_CONTRATS);
        if (!dir.exists()) dir.mkdirs();

        String nomFichier = request.getTypeContrat() + "_" + request.getReferenceEntite() + ".pdf";
        String cheminComplet = DOSSIER_CONTRATS + nomFichier;

        try {
            creerPdf(cheminComplet, request.getDonneesContrat(), request.getTypeContrat());
        } catch (IOException e) {
            log.error("Erreur lors de la création du PDF", e);
            throw new RuntimeException("Erreur de génération PDF");
        }

        DocumentContrat contrat = DocumentContrat.builder()
                .clientId(request.getClientId())
                .referenceEntite(request.getReferenceEntite())
                .typeContrat(request.getTypeContrat())
                .cheminFichierPdf(cheminComplet)
                .statut(StatutContrat.EN_ATTENTE_SIGNATURE)
                .build();

        return toDTO(contratRepository.save(contrat));
    }

    @Transactional
    public ContratResponseDTO signerContrat(UUID contratId, String signatureHash) {
        DocumentContrat contrat = contratRepository.findById(contratId)
                .orElseThrow(() -> new RuntimeException("Contrat introuvable"));

        if (contrat.getStatut() != StatutContrat.EN_ATTENTE_SIGNATURE) {
            throw new RuntimeException("Le contrat ne peut pas être signé dans cet état.");
        }

        contrat.setSignatureNumerique(signatureHash);
        contrat.setStatut(StatutContrat.SIGNE);
        log.info("Contrat {} signé électroniquement", contratId);

        return toDTO(contratRepository.save(contrat));
    }

    public List<ContratResponseDTO> getContratsClient(UUID clientId) {
        return contratRepository.findByClientIdOrderByCreatedAtDesc(clientId).stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    private void creerPdf(String chemin, Map<String, String> donnees, String titre) throws IOException {
        try (PDDocument document = new PDDocument()) {
            PDPage page = new PDPage();
            document.addPage(page);

            try (PDPageContentStream contentStream = new PDPageContentStream(document, page)) {
                contentStream.beginText();
                contentStream.setFont(new PDType1Font(Standard14Fonts.FontName.HELVETICA_BOLD), 16);
                contentStream.newLineAtOffset(50, 700);
                contentStream.showText("AGIR FINANCE - CONTRAT : " + titre);
                
                contentStream.setFont(new PDType1Font(Standard14Fonts.FontName.HELVETICA), 12);
                contentStream.newLineAtOffset(0, -30);

                if (donnees != null) {
                    for (Map.Entry<String, String> entry : donnees.entrySet()) {
                        contentStream.showText(entry.getKey() + " : " + entry.getValue());
                        contentStream.newLineAtOffset(0, -20);
                    }
                }
                
                contentStream.newLineAtOffset(0, -50);
                contentStream.showText("Ce document est généré électroniquement.");
                contentStream.endText();
            }
            document.save(chemin);
        }
    }

    private ContratResponseDTO toDTO(DocumentContrat contrat) {
        return ContratResponseDTO.builder()
                .id(contrat.getId())
                .clientId(contrat.getClientId())
                .typeContrat(contrat.getTypeContrat())
                .cheminFichierPdf(contrat.getCheminFichierPdf())
                .statut(contrat.getStatut())
                .createdAt(contrat.getCreatedAt())
                .build();
    }
}
