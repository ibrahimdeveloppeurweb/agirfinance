package com.agirfinance.tarification_service.service;

import com.agirfinance.tarification_service.domain.RegleTarification;
import com.agirfinance.tarification_service.domain.TypeOperation;
import com.agirfinance.tarification_service.dto.SimulationRequestDTO;
import com.agirfinance.tarification_service.dto.SimulationResponseDTO;
import com.agirfinance.tarification_service.repository.TarificationRepository;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;

@Service
@RequiredArgsConstructor
@Slf4j
public class TarificationService {

    private final TarificationRepository repository;

    @PostConstruct
    public void initDefaultRules() {
        if (repository.count() == 0) {
            log.info("Initialisation des règles de tarification par défaut (Zéro frais cachés)");

            repository.save(RegleTarification.builder()
                    .typeOperation(TypeOperation.VIREMENT_INTERNE)
                    .montantFixe(BigDecimal.ZERO)
                    .pourcentage(BigDecimal.ZERO)
                    .description("Virement entre comptes AGIR - 100% Gratuit")
                    .build());

            repository.save(RegleTarification.builder()
                    .typeOperation(TypeOperation.DEPOT_MOMO)
                    .montantFixe(BigDecimal.ZERO)
                    .pourcentage(BigDecimal.ZERO)
                    .description("Dépôt via Mobile Money - Frais absorbés par AGIR")
                    .build());

            repository.save(RegleTarification.builder()
                    .typeOperation(TypeOperation.RETRAIT_MOMO)
                    .montantFixe(BigDecimal.ZERO)
                    .pourcentage(new BigDecimal("0.01")) // 1% de frais
                    .description("Retrait vers Mobile Money - 1% de frais opérateur")
                    .build());

            repository.save(RegleTarification.builder()
                    .typeOperation(TypeOperation.PENALITE_RETARD)
                    .montantFixe(new BigDecimal("500.00")) // 500 fixes
                    .pourcentage(new BigDecimal("0.01")) // + 1% par jour
                    .plafondMax(new BigDecimal("0.10")) // PLAFOND STRICT : max 10% de la dette
                    .description("Pénalité de retard - 500 + 1%/j (Plafonné à 10% du capital)")
                    .build());
        }
    }

    public SimulationResponseDTO simulerFrais(SimulationRequestDTO request) {
        if (request.getTypeOperation() == TypeOperation.PENALITE_RETARD) {
            return calculerPenaliteRetard(request.getMontantInitial(), request.getJoursRetard() != null ? request.getJoursRetard() : 0);
        }

        RegleTarification regle = repository.findByTypeOperation(request.getTypeOperation())
                .orElseThrow(() -> new RuntimeException("Règle non définie pour: " + request.getTypeOperation()));

        BigDecimal fraisBase = regle.getMontantFixe();
        BigDecimal fraisPourcentage = request.getMontantInitial().multiply(regle.getPourcentage());
        BigDecimal totalFrais = fraisBase.add(fraisPourcentage).setScale(2, RoundingMode.HALF_UP);

        // Appliquer plafond si défini
        if (regle.getPlafondMax() != null && totalFrais.compareTo(regle.getPlafondMax()) > 0) {
            totalFrais = regle.getPlafondMax();
        }

        return SimulationResponseDTO.builder()
                .montantInitial(request.getMontantInitial())
                .montantFrais(totalFrais)
                .montantTotal(request.getMontantInitial().add(totalFrais))
                .explication(regle.getDescription())
                .build();
    }

    private SimulationResponseDTO calculerPenaliteRetard(BigDecimal montantDette, int joursRetard) {
        RegleTarification regle = repository.findByTypeOperation(TypeOperation.PENALITE_RETARD)
                .orElseThrow(() -> new RuntimeException("Règle de pénalité non définie"));

        if (joursRetard <= 0) {
            return SimulationResponseDTO.builder()
                    .montantInitial(montantDette)
                    .montantFrais(BigDecimal.ZERO)
                    .montantTotal(montantDette)
                    .explication("Aucun retard. 0 frais.")
                    .build();
        }

        BigDecimal fraisFixe = regle.getMontantFixe();
        // 1% par jour de retard
        BigDecimal pourcentageCumule = regle.getPourcentage().multiply(new BigDecimal(joursRetard));
        BigDecimal fraisVariables = montantDette.multiply(pourcentageCumule);
        
        BigDecimal totalFraisCalcules = fraisFixe.add(fraisVariables);

        // PLAFONNEMENT ETHIQUE (ex: pas plus de 10% du montant de la dette)
        BigDecimal plafond = montantDette.multiply(regle.getPlafondMax());
        
        BigDecimal fraisFinaux = totalFraisCalcules;
        String explication = regle.getDescription();

        if (totalFraisCalcules.compareTo(plafond) > 0) {
            fraisFinaux = plafond;
            explication += " [PLAFOND DE PROTECTION ATTEINT]";
        }

        fraisFinaux = fraisFinaux.setScale(2, RoundingMode.HALF_UP);

        return SimulationResponseDTO.builder()
                .montantInitial(montantDette)
                .montantFrais(fraisFinaux)
                .montantTotal(montantDette.add(fraisFinaux))
                .explication(explication)
                .build();
    }
}
