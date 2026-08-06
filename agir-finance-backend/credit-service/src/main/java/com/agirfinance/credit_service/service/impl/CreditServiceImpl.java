package com.agirfinance.credit_service.service.impl;

import com.agirfinance.credit_service.domain.Credit;
import com.agirfinance.credit_service.domain.Echeancier;
import com.agirfinance.credit_service.domain.StatutCredit;
import com.agirfinance.credit_service.domain.StatutEcheance;
import com.agirfinance.credit_service.dto.CreditRequestDTO;
import com.agirfinance.credit_service.dto.CreditResponseDTO;
import com.agirfinance.credit_service.dto.EcheancierResponseDTO;
import com.agirfinance.credit_service.mapper.CreditMapper;
import com.agirfinance.credit_service.repository.CreditRepository;
import com.agirfinance.credit_service.repository.EcheancierRepository;
import com.agirfinance.credit_service.service.CreditService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class CreditServiceImpl implements CreditService {

    private final CreditRepository creditRepository;
    private final EcheancierRepository echeancierRepository;
    private final CreditMapper creditMapper;

    @Override
    @Transactional
    public CreditResponseDTO createCredit(CreditRequestDTO requestDTO) {
        log.info("Création d'une demande de crédit pour le client: {}", requestDTO.getClientId());

        BigDecimal tauxParDefaut = new BigDecimal("0.05"); // 5% de taux par défaut

        Credit credit = Credit.builder()
                .clientId(requestDTO.getClientId())
                .montant(requestDTO.getMontant())
                .dureeMois(requestDTO.getDureeMois())
                .typeCredit(requestDTO.getTypeCredit())
                .taux(tauxParDefaut)
                .statut(StatutCredit.EN_ATTENTE)
                .build();

        Credit savedCredit = creditRepository.save(credit);
        genererEcheancier(savedCredit);

        return creditMapper.toCreditResponseDTO(savedCredit);
    }

    private void genererEcheancier(Credit credit) {
        BigDecimal montantTotal = credit.getMontant().multiply(BigDecimal.ONE.add(credit.getTaux()));
        BigDecimal mensualite = montantTotal.divide(BigDecimal.valueOf(credit.getDureeMois()), 2, RoundingMode.HALF_UP);

        List<Echeancier> echeances = new ArrayList<>();
        LocalDate dateDebut = LocalDate.now().plusMonths(1);

        for (int i = 0; i < credit.getDureeMois(); i++) {
            Echeancier echeancier = Echeancier.builder()
                    .credit(credit)
                    .montantDu(mensualite)
                    .dateEcheance(dateDebut.plusMonths(i))
                    .statut(StatutEcheance.EN_ATTENTE)
                    .build();
            echeances.add(echeancier);
        }

        echeancierRepository.saveAll(echeances);
    }

    @Override
    public CreditResponseDTO getCreditById(UUID id) {
        Credit credit = creditRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Crédit introuvable avec l'ID: " + id));
        return creditMapper.toCreditResponseDTO(credit);
    }

    @Override
    public List<CreditResponseDTO> getCreditsByClientId(UUID clientId) {
        return creditRepository.findByClientId(clientId).stream()
                .map(creditMapper::toCreditResponseDTO)
                .collect(Collectors.toList());
    }

    @Override
    public List<EcheancierResponseDTO> getEcheancierByCreditId(UUID creditId) {
        return echeancierRepository.findByCreditId(creditId).stream()
                .map(creditMapper::toEcheancierResponseDTO)
                .collect(Collectors.toList());
    }
}
