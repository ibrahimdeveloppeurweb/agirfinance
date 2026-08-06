package com.agirfinance.dashboard_service.service;

import com.agirfinance.dashboard_service.client.CompteClient;
import com.agirfinance.dashboard_service.client.CreditClient;
import com.agirfinance.dashboard_service.client.CreditDTO;
import com.agirfinance.dashboard_service.domain.DashboardPreferences;
import com.agirfinance.dashboard_service.dto.DashboardSummaryDTO;
import com.agirfinance.dashboard_service.dto.PreferencesRequestDTO;
import com.agirfinance.dashboard_service.repository.DashboardPreferencesRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class DashboardService {

    private final CompteClient compteClient;
    private final CreditClient creditClient;
    private final DashboardPreferencesRepository preferencesRepository;

    public DashboardSummaryDTO getDashboardSummary(UUID clientId) {
        log.info("Récupération du tableau de bord pour le client: {}", clientId);

        // 1. Récupération des préférences (ou création par défaut)
        DashboardPreferences preferences = preferencesRepository.findByClientId(clientId)
                .orElseGet(() -> createDefaultPreferences(clientId));

        // 2. Récupération du solde depuis compte-service
        BigDecimal soldeTotal = BigDecimal.ZERO;
        try {
            soldeTotal = compteClient.getSoldeTotalClient(clientId);
        } catch (Exception e) {
            log.error("Erreur lors de l'appel à compte-service pour le client {}: {}", clientId, e.getMessage());
            // On peut définir un fallback ou remonter l'erreur selon le besoin
        }

        // 3. Récupération des crédits depuis credit-service
        List<CreditDTO> credits = List.of();
        try {
            credits = creditClient.getCreditsByClientId(clientId);
        } catch (Exception e) {
            log.error("Erreur lors de l'appel à credit-service pour le client {}: {}", clientId, e.getMessage());
        }

        // Filtre des crédits actifs (en supposant statuts DEBOURSE ou similaire, on prend tous ici pour l'exemple)
        int nombreCreditsActifs = credits.size();
        BigDecimal montantTotalCredits = credits.stream()
                .map(CreditDTO::getMontant)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        // 4. Construction du DTO
        return DashboardSummaryDTO.builder()
                .clientId(clientId)
                .soldeTotal(soldeTotal)
                .nombreCreditsActifs(nombreCreditsActifs)
                .montantTotalCredits(montantTotalCredits)
                .modeLectureSimplifiee(preferences.isModeLectureSimplifiee())
                .build();
    }

    public DashboardPreferences updatePreferences(UUID clientId, PreferencesRequestDTO requestDTO) {
        DashboardPreferences preferences = preferencesRepository.findByClientId(clientId)
                .orElseGet(() -> createDefaultPreferences(clientId));

        preferences.setModeLectureSimplifiee(requestDTO.isModeLectureSimplifiee());
        preferences.setNotificationsActives(requestDTO.isNotificationsActives());

        return preferencesRepository.save(preferences);
    }

    private DashboardPreferences createDefaultPreferences(UUID clientId) {
        DashboardPreferences defaultPrefs = DashboardPreferences.builder()
                .clientId(clientId)
                .modeLectureSimplifiee(false)
                .notificationsActives(true)
                .build();
        return preferencesRepository.save(defaultPrefs);
    }
}
