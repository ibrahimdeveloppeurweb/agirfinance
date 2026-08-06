package com.agirfinance.contrat_service.domain;

public enum StatutContrat {
    GENERE,      // Le PDF est créé
    EN_ATTENTE_SIGNATURE, 
    SIGNE,       // Le client a validé via OTP/Biométrie
    ANNULE
}
