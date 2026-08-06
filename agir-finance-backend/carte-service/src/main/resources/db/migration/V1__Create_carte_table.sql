CREATE TABLE carte (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    compte_id UUID NOT NULL,
    type_carte VARCHAR(50) NOT NULL,
    statut VARCHAR(50) NOT NULL,
    token_pci VARCHAR(255) NOT NULL,
    plafond_mensuel DECIMAL(19, 2) NOT NULL,
    cumul_depenses_mensuelles DECIMAL(19, 2) DEFAULT 0.0,
    date_expiration DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_carte_compte_id ON carte(compte_id);
