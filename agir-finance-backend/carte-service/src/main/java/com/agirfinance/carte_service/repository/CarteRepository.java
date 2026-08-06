package com.agirfinance.carte_service.repository;

import com.agirfinance.carte_service.domain.CarteBancaire;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface CarteRepository extends JpaRepository<CarteBancaire, UUID> {
    List<CarteBancaire> findByCompteId(UUID compteId);
    Optional<CarteBancaire> findByTokenPci(String tokenPci);
}
