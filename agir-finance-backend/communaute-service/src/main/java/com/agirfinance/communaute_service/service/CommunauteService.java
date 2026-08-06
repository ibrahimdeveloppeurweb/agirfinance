package com.agirfinance.communaute_service.service;

import com.agirfinance.communaute_service.domain.CautionMorale;
import com.agirfinance.communaute_service.domain.StatutCaution;
import com.agirfinance.communaute_service.dto.CautionRequestDTO;
import com.agirfinance.communaute_service.dto.CautionResponseDTO;
import com.agirfinance.communaute_service.repository.CautionMoraleRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class CommunauteService {

    private final CautionMoraleRepository cautionMoraleRepository;

    @Transactional
    public CautionResponseDTO demanderCaution(CautionRequestDTO request) {
        log.info("Demande de caution morale initiée par l'emprunteur {} auprès du garant {}", request.getEmprunteurId(), request.getGarantId());

        CautionMorale caution = CautionMorale.builder()
                .emprunteurId(request.getEmprunteurId())
                .garantId(request.getGarantId())
                .demandeCreditId(request.getDemandeCreditId())
                .montantGaranti(request.getMontantGaranti())
                .statut(StatutCaution.EN_ATTENTE)
                .build();

        // Plus tard: Émission d'un événement RabbitMQ pour notifier le garant par SMS/Appel (notification-service)
        return toDTO(cautionMoraleRepository.save(caution));
    }

    @Transactional
    public CautionResponseDTO validerCaution(UUID cautionId, String commentaire) {
        CautionMorale caution = cautionMoraleRepository.findById(cautionId)
                .orElseThrow(() -> new RuntimeException("Caution introuvable"));

        if (caution.getStatut() != StatutCaution.EN_ATTENTE) {
            throw new RuntimeException("Cette caution a déjà été traitée");
        }

        caution.setStatut(StatutCaution.VALIDEE);
        caution.setCommentaireGarant(commentaire);
        log.info("Caution {} validée par le garant", cautionId);

        return toDTO(cautionMoraleRepository.save(caution));
    }

    @Transactional
    public CautionResponseDTO refuserCaution(UUID cautionId, String motif) {
        CautionMorale caution = cautionMoraleRepository.findById(cautionId)
                .orElseThrow(() -> new RuntimeException("Caution introuvable"));

        if (caution.getStatut() != StatutCaution.EN_ATTENTE) {
            throw new RuntimeException("Cette caution a déjà été traitée");
        }

        caution.setStatut(StatutCaution.REFUSEE);
        caution.setCommentaireGarant(motif);
        log.info("Caution {} refusée par le garant", cautionId);

        return toDTO(cautionMoraleRepository.save(caution));
    }

    public List<CautionResponseDTO> getDemandesPourGarant(UUID garantId) {
        return cautionMoraleRepository.findByGarantIdOrderByCreatedAtDesc(garantId)
                .stream().map(this::toDTO).collect(Collectors.toList());
    }

    private CautionResponseDTO toDTO(CautionMorale caution) {
        return CautionResponseDTO.builder()
                .id(caution.getId())
                .emprunteurId(caution.getEmprunteurId())
                .garantId(caution.getGarantId())
                .demandeCreditId(caution.getDemandeCreditId())
                .montantGaranti(caution.getMontantGaranti())
                .statut(caution.getStatut())
                .commentaireGarant(caution.getCommentaireGarant())
                .createdAt(caution.getCreatedAt())
                .build();
    }
}
