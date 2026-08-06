CREATE TABLE contrat (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    type_contrat VARCHAR(50) NOT NULL,
    reference_document VARCHAR(100) NOT NULL UNIQUE,
    client_id UUID NOT NULL,
    statut VARCHAR(50) NOT NULL,
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE signature (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    contrat_id UUID NOT NULL REFERENCES contrat(id),
    client_id UUID NOT NULL,
    empreinte_accord VARCHAR(255) NOT NULL,
    date_signature TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_contrat_client ON contrat(client_id);
CREATE INDEX idx_signature_contrat ON signature(contrat_id);
