package com.agirfinance.virement_service.service;

import com.agirfinance.virement_service.domain.StatutVirement;
import com.agirfinance.virement_service.domain.Virement;
import com.agirfinance.virement_service.dto.VirementRequestDTO;
import com.agirfinance.virement_service.dto.VirementResponseDTO;
import com.agirfinance.virement_service.mapper.VirementMapper;
import com.agirfinance.virement_service.repository.VirementRepository;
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
public class VirementService {

    private final VirementRepository virementRepository;
    private final VirementMapper virementMapper;

    @Transactional
    public VirementResponseDTO initierVirement(VirementRequestDTO request) {
        log.info("Initiation virement de {} depuis {} vers {}", request.getMontant(), request.getCompteExpediteurId(), request.getCompteBeneficiaireId());

        if (request.getCompteExpediteurId().equals(request.getCompteBeneficiaireId())) {
            throw new RuntimeException("L'expéditeur et le bénéficiaire doivent être différents.");
        }

        String refTransaction = "VIR-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        Virement virement = Virement.builder()
                .compteExpediteurId(request.getCompteExpediteurId())
                .compteBeneficiaireId(request.getCompteBeneficiaireId())
                .montant(request.getMontant())
                .motif(request.getMotif())
                .referenceTransaction(refTransaction)
                .statut(StatutVirement.EN_ATTENTE)
                .build();

        virement = virementRepository.save(virement);

        // --- MOCK MOCK MOCK ---
        // Ici, nous devrions appeler le compte-service via Feign pour vérifier le solde et effectuer les mouvements.
        // Puisque le compte-service n'est pas encore finalisé, nous simulons le succès de cette opération.
        log.info("Appel [Mock] au compte-service pour débiter et créditer les soldes...");
        boolean soldeSuffisant = true;

        if (soldeSuffisant) {
            virement.setStatut(StatutVirement.SUCCES);
            log.info("Virement réussi. Réf: {}", refTransaction);
        } else {
            virement.setStatut(StatutVirement.ECHEC);
            log.error("Virement échoué (solde insuffisant). Réf: {}", refTransaction);
            throw new RuntimeException("Solde insuffisant pour effectuer le virement");
        }

        return virementMapper.toResponseDTO(virementRepository.save(virement));
    }

    public List<VirementResponseDTO> getHistoriqueCompte(UUID compteId) {
        return virementRepository.findHistoriqueByCompteId(compteId).stream()
                .map(virementMapper::toResponseDTO)
                .collect(Collectors.toList());
    }

    public VirementResponseDTO getRecuByReference(String referenceTransaction) {
        Virement virement = virementRepository.findByReferenceTransaction(referenceTransaction)
                .orElseThrow(() -> new RuntimeException("Transaction introuvable"));
        return virementMapper.toResponseDTO(virement);
    }
}
