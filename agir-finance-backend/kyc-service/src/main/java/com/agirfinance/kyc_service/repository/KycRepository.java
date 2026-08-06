package com.agirfinance.kyc_service.repository;

import com.agirfinance.kyc_service.domain.ProfilKyc;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface KycRepository extends JpaRepository<ProfilKyc, UUID> {
    Optional<ProfilKyc> findByClientId(UUID clientId);
}
