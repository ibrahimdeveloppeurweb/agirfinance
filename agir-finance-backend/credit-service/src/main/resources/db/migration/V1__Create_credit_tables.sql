CREATE TABLE credit (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_id UUID NOT NULL,
    montant DECIMAL(19, 2) NOT NULL,
    duree_mois INTEGER NOT NULL,
    taux DECIMAL(5, 2) NOT NULL,
    type_credit VARCHAR(50) NOT NULL,
    statut VARCHAR(50) NOT NULL,
    date_demande TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE echeancier (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    credit_id UUID NOT NULL REFERENCES credit(id),
    montant_du DECIMAL(19, 2) NOT NULL,
    date_echeance DATE NOT NULL,
    statut VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_credit_client ON credit(client_id);
CREATE INDEX idx_echeancier_credit ON echeancier(credit_id);
