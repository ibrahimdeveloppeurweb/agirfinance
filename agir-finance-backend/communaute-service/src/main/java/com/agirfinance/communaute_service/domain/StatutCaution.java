package com.agirfinance.communaute_service.domain;

public enum StatutCaution {
    EN_ATTENTE, // En attente de validation par le garant
    VALIDEE,    // Le garant a accepté
    REFUSEE     // Le garant a refusé
}
