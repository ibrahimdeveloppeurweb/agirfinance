CREATE TABLE referent_communautaire (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL UNIQUE,
    type_autorite VARCHAR(50) NOT NULL,
    score_reputation INTEGER NOT NULL DEFAULT 100,
    statut VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE caution_morale (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    referent_id UUID NOT NULL REFERENCES referent_communautaire(id),
    client_id UUID NOT NULL,
    statut VARCHAR(50) NOT NULL,
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    date_revocation TIMESTAMP
);

CREATE INDEX idx_caution_referent ON caution_morale(referent_id);
CREATE INDEX idx_caution_client ON caution_morale(client_id);
